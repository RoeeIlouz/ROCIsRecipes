import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rocis_recipes/features/box/ui/recipe_box_screen.dart';
import 'package:rocis_recipes/features/pantry/settings_repository.dart';
import 'package:rocis_recipes/l10n/app_localizations.dart';

/// Lets the user tick which collections a recipe belongs to, or make a new one for it.
Future<void> showCollectionsSheet(BuildContext context, String recipeId) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => _CollectionsSheet(recipeId: recipeId),
    );

class _CollectionsSheet extends StatelessWidget {
  const _CollectionsSheet({required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsRepository>();
    final mine = settings.collectionsOf(recipeId);
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              l10n.boxCollections,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          for (final name in settings.collections.keys)
            CheckboxListTile(
              key: Key('collection_toggle_$name'),
              title: Text(name),
              value: mine.contains(name),
              onChanged: (v) =>
                  settings.setInCollection(recipeId, name, v ?? false),
            ),
          ListTile(
            key: const Key('collection_new'),
            leading: const Icon(Icons.add),
            title: Text(l10n.boxNewCollection),
            onTap: () async {
              final name = (await askCollectionName(context))?.trim();
              if (name == null || name.isEmpty) return;
              await settings.addCollection(name);
              await settings.setInCollection(recipeId, name, true);
            },
          ),
        ],
      ),
    );
  }
}
