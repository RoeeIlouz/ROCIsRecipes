import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:rocis_recipes/core/text/hebrew_normalizer.dart';
import 'package:rocis_recipes/features/pantry/settings_repository.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';
import 'package:rocis_recipes/features/recipes/recipe_filters.dart';
import 'package:rocis_recipes/features/recipes/recipe_repository.dart';
import 'package:rocis_recipes/features/recipes/ui/recipe_card.dart';
import 'package:rocis_recipes/features/recipes/ui/recipe_photo.dart';
import 'package:rocis_recipes/l10n/app_localizations.dart';

/// The recipes the user keeps: everything they wrote or imported, and every recipe they saved, newest
/// first. Collections narrow it down; search finds a dish by name.
List<Recipe> boxRecipes(
  RecipeRepository recipes,
  SettingsRepository settings, {
  String? collection,
  String query = '',
}) {
  final saved = settings.favoriteIds.toList();
  final own = recipes.all.where((r) => r.isUserCreated).map((r) => r.id);
  final ids = <String>{...saved.reversed, ...own};
  final inCollection = collection == null
      ? null
      : (settings.collections[collection] ?? const <String>[]).toSet();
  final q = normalizeText(query);
  return [
    for (final id in ids)
      if (inCollection == null || inCollection.contains(id))
        if (recipes.byId(id) case final r?)
          if (q.isEmpty ||
              normalizeText(r.titleHe).contains(q) ||
              normalizeText(r.titleEn ?? '').contains(q))
            r,
  ];
}

class RecipeBoxScreen extends StatefulWidget {
  const RecipeBoxScreen({super.key});

  @override
  State<RecipeBoxScreen> createState() => _RecipeBoxScreenState();
}

class _RecipeBoxScreenState extends State<RecipeBoxScreen> {
  final _search = TextEditingController();
  String? _collection;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _newCollection() async {
    final name = await askCollectionName(context);
    if (name == null || !mounted) return;
    await context.read<SettingsRepository>().addCollection(name);
    if (mounted) setState(() => _collection = name.trim());
  }

  Future<void> _deleteCollection(String name) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.boxDeleteCollection(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            key: const Key('box_confirm_delete_collection'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await context.read<SettingsRepository>().deleteCollection(name);
    if (mounted && _collection == name) setState(() => _collection = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final settings = context.watch<SettingsRepository>();
    final collections = settings.collections.keys.toList();
    final selected = collections.contains(_collection) ? _collection : null;
    final recipes = boxRecipes(
      context.watch<RecipeRepository>(),
      settings,
      collection: selected,
      query: _search.text,
    );

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('box_add'),
        onPressed: () => context.push('/recipe-edit'),
        icon: const Icon(Icons.add),
        label: Text(l10n.boxAdd),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.boxTitle,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      key: const Key('box_what_to_cook'),
                      onPressed: () => context.push('/suggestions'),
                      icon: const Icon(Icons.restaurant_menu_rounded),
                      label: Text(l10n.boxWhatToCook),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: TextField(
                  key: const Key('box_search'),
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.boxSearch,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    isDense: true,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 56,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  children: [
                    _chip(
                      l10n.boxAll,
                      selected == null,
                      () => setState(() => _collection = null),
                      key: const Key('box_collection_all'),
                    ),
                    for (final name in collections)
                      _chip(
                        name,
                        selected == name,
                        () => setState(() => _collection = name),
                        onLongPress: () => _deleteCollection(name),
                        key: Key('box_collection_$name'),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ActionChip(
                        key: const Key('box_new_collection'),
                        avatar: const Icon(Icons.add, size: 18),
                        label: Text(l10n.boxNewCollection),
                        onPressed: _newCollection,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (recipes.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      _search.text.isNotEmpty || selected != null
                          ? l10n.boxNoMatch
                          : l10n.boxEmpty,
                      key: const Key('box_empty'),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 240,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: recipes.length,
                  itemBuilder: (context, i) =>
                      BoxRecipeTile(recipe: recipes[i]),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
    String label,
    bool selected,
    VoidCallback onTap, {
    VoidCallback? onLongPress,
    Key? key,
  }) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: GestureDetector(
      onLongPress: onLongPress,
      child: ChoiceChip(
        key: key,
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    ),
  );
}

/// A photo-first card: the dish fills the card and its name sits underneath.
class BoxRecipeTile extends StatelessWidget {
  const BoxRecipeTile({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return InkWell(
      key: Key('box_recipe_${recipe.id}'),
      borderRadius: BorderRadius.circular(20),
      onTap: () => context.push('/recipe/${recipe.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) => RecipePhotoView(
                photo: recipe.photo,
                filePath: recipe.imagePath,
                kind: recipeKind(recipe),
                width: c.maxWidth,
                height: c.maxHeight,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            recipeTitle(context, recipe),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            l10n.boxMinutes(recipe.totalMinutes),
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// Asks for a new collection's name; null when cancelled.
Future<String?> askCollectionName(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.boxNewCollection),
      content: TextField(
        key: const Key('box_collection_name'),
        controller: controller,
        autofocus: true,
        decoration: InputDecoration(hintText: l10n.boxCollectionHint),
        onSubmitted: (v) => Navigator.pop(ctx, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('box_collection_create'),
          onPressed: () => Navigator.pop(ctx, controller.text),
          child: Text(l10n.boxCreate),
        ),
      ],
    ),
  );
}
