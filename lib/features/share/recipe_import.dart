import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:rocis_recipes/features/ai/ai_ui.dart';
import 'package:rocis_recipes/features/ai/recipe_ai.dart';
import 'package:rocis_recipes/features/ai/recipe_draft.dart';
import 'package:rocis_recipes/features/catalog/ingredient_catalog.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';
import 'package:rocis_recipes/features/recipes/recipe_web.dart';
import 'package:rocis_recipes/features/share/caption_recipe.dart';
import 'package:rocis_recipes/features/share/shared_recipe.dart';
import 'package:rocis_recipes/l10n/app_localizations.dart';

/// What an import is doing, for the progress text.
enum ImportStage { page, ai }

class ImportOutcome {
  const ImportOutcome(
    this.recipe, {
    this.aiDraft = false,
    this.detail,
    this.pageUnreachable = false,
    this.untranslated = false,
  });

  /// The draft, with the link it came from; null when no recipe could be read.
  final Recipe? recipe;

  /// The AI wrote or translated part of it, so the user should check it.
  final bool aiDraft;

  /// Why the AI failed, when it did.
  final String? detail;

  /// The link could not be opened at all (as opposed to opened with no recipe on it).
  final bool pageUnreachable;

  /// Some of the text is still in another language because the AI could not translate it.
  final bool untranslated;
}

/// Reads a recipe from [text]: a link (shared or pasted), a caption, or both. Used by the share screen
/// and by "import from a link" in the editor, so both read recipes the same way:
///
/// 1. A recipe site's own recipe data. Hebrew sites are used as they are; for other languages the
///    ingredient lines are matched to the catalog and only the words go to the AI to translate.
/// 2. A post's caption (Instagram's preview tags, TikTok's embed endpoint) or pasted text: a list-style
///    recipe is read as written, nothing invented, and only its words are translated.
/// 3. Only free prose with no ingredient list is given to the AI to read whole.
///
/// [source] is the link to remember when [text] itself has none (a caption pasted for a shared post).
Future<ImportOutcome> importRecipe(
  BuildContext context,
  String text, {
  Uri? source,
  void Function(ImportStage stage)? onStage,
}) async {
  final web = context.read<WebPageSource>();
  final catalog = context.read<IngredientCatalog>();
  final link = firstLinkIn(text);
  final origin = link ?? source;

  ImportOutcome done(
    Recipe? r, {
    bool aiDraft = false,
    String? detail,
    bool untranslated = false,
  }) => ImportOutcome(
    r == null || origin == null ? r : r.withSourceUrl(origin.toString()),
    aiDraft: aiDraft,
    detail: detail,
    untranslated: untranslated,
  );

  String? preview;
  Map<String, dynamic>? pageRecipe;
  var reached = false;
  if (link != null) {
    final html = await web.fetch(link);
    if (html != null) {
      reached = true;
      pageRecipe = recipeJsonFromHtml(html);
      if (pageRecipe == null) preview = pagePreviewText(html);
    }
    // TikTok pages carry no caption for apps, but its public embed endpoint does.
    final oembed = oembedUriFor(link);
    if (pageRecipe == null && preview == null && oembed != null) {
      final body = await web.fetch(oembed);
      if (body != null) {
        reached = true;
        preview = captionFromOembed(body);
      }
    }
    if (!context.mounted) return const ImportOutcome(null);
  }

  Recipe? recipe;
  if (pageRecipe != null) {
    final draft = recipeFromAiJson(pageRecipe, catalog);
    if (draft != null && recipeJsonIsHebrew(pageRecipe)) return done(draft);
    recipe = recipeFromPageJson(pageRecipe, catalog) ?? draft;
  } else {
    recipe = recipeFromCaption(aiTextForShare(text, preview), catalog);
  }

  if (recipe != null) {
    final translated = await _translate(context, recipe, onStage);
    final result = translated.recipe ?? recipe;
    return done(
      result,
      aiDraft: translated.recipe != null,
      detail: translated.detail,
      untranslated: _hasForeignText(result),
    );
  }

  // Free prose: the AI reads it whole. A bare link that gave nothing has nothing to read.
  final prose = cleanCaption(aiTextForShare(text, preview));
  if (prose.isEmpty) {
    return ImportOutcome(null, pageUnreachable: link != null && !reached);
  }
  if (!context.mounted) return const ImportOutcome(null);
  final read = await _readWithAi(context, prose, catalog, onStage);
  return done(read.recipe, aiDraft: true, detail: read.detail);
}

class _AiResult {
  const _AiResult(this.recipe, [this.detail]);
  final Recipe? recipe;
  final String? detail;
}

/// [recipe] with its foreign title, steps and unknown ingredient names translated into Hebrew; a null
/// recipe when nothing needed it or the AI is missing or answered badly.
Future<_AiResult> _translate(
  BuildContext context,
  Recipe recipe,
  void Function(ImportStage stage)? onStage,
) async {
  final pending = <String>{
    if (needsHebrew(recipe.titleHe)) recipe.titleHe,
    for (final s in recipe.steps)
      if (needsHebrew(s.textHe)) s.textHe,
    for (final i in recipe.ingredients)
      if (i.ingredientId.startsWith('custom:') &&
          needsHebrew(i.ingredientId.substring(7)))
        i.ingredientId.substring(7),
  }.toList();
  if (pending.isEmpty || !context.mounted) return const _AiResult(null);
  final ai = context.read<RecipeAi>();
  final l10n = AppLocalizations.of(context);
  onStage?.call(ImportStage.ai);
  ai.warmUp();
  if (!await ensureAiModel(context)) return const _AiResult(null);
  try {
    final hebrew = await ai.translateToHebrew(pending);
    if (hebrew == null) return const _AiResult(null);
    return _AiResult(
      translateRecipe(recipe, Map.fromIterables(pending, hebrew)),
    );
  } catch (e) {
    return _AiResult(null, aiErrorText(l10n, e));
  }
}

Future<_AiResult> _readWithAi(
  BuildContext context,
  String text,
  IngredientCatalog catalog,
  void Function(ImportStage stage)? onStage,
) async {
  final ai = context.read<RecipeAi>();
  final l10n = AppLocalizations.of(context);
  onStage?.call(ImportStage.ai);
  ai.warmUp();
  if (!await ensureAiModel(context)) return const _AiResult(null);
  try {
    final json = await ai.readRecipe(text: text);
    return _AiResult(json == null ? null : recipeFromAiJson(json, catalog));
  } catch (e) {
    return _AiResult(null, aiErrorText(l10n, e));
  }
}

/// Whether the title, a step or an unknown ingredient name is still in another language.
bool _hasForeignText(Recipe r) =>
    needsHebrew(r.titleHe) ||
    r.steps.any((s) => needsHebrew(s.textHe)) ||
    r.ingredients.any(
      (i) =>
          i.ingredientId.startsWith('custom:') &&
          needsHebrew(i.ingredientId.substring(7)),
    );
