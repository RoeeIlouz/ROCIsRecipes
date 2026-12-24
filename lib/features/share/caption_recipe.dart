import 'package:rocis_recipes/features/ai/recipe_draft.dart';
import 'package:rocis_recipes/features/catalog/ingredient_catalog.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';

final _bidi = RegExp(r'[\u200e\u200f\u202a-\u202e\u2066-\u2069]');
final _hashtag = RegExp(r'#[\w֐-׿]+');

/// A social post caption without what the page wraps around it ("121 likes, 0 comments - chef on
/// November 22: "...""), invisible direction marks and hashtags.
String cleanCaption(String text) {
  var s = text.replaceAll(_bidi, '').replaceAll('\r', '');
  final quoted = RegExp(
    r'^[^\n"]{0,200}?:\s*"(.*)"\s*\.?\s*$',
    dotAll: true,
  ).firstMatch(s.trim());
  if (quoted != null) s = quoted.group(1)!;
  final lines = <String>[];
  for (final line in s.split('\n')) {
    final t = line.replaceAll(_hashtag, '').trimRight();
    // A line that was only hashtags (and maybe an emoji) is dropped.
    if (line.contains('#') && !RegExp(r'[A-Za-z֐-׿]{3,}').hasMatch(t)) {
      continue;
    }
    lines.add(t);
  }
  return lines.join('\n').replaceAll(RegExp(r'\n{3,}'), '\n\n').trim();
}

final _bullet = RegExp(r'^\s*(?:[-•*▪●◦·–]|\d+[.)])\s+');
final _emoji = RegExp(
  r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\u{FE0F}\u{200D}]',
  unicode: true,
);
final _ingredientHeader = RegExp(
  r'ingredient|מצרכים|מרכיבים|רכיבים',
  caseSensitive: false,
);
final _methodHeader = RegExp(
  r'method|instruction|direction|steps|how to|preparation|הוראות|אופן ההכנה|הכנה',
  caseSensitive: false,
);
final _otherHeader = RegExp(
  r'note|storage|heating|reheat|tip|serv|macro|calorie|nutrition|הערות|אחסון|טיפ',
  caseSensitive: false,
);
final _servings = RegExp(
  r'(?:makes|serves|servings?:?|yield:?|מנות:?)\s*(\d+)|(\d+)\s*(?:servings|portions|מנות)',
  caseSensitive: false,
);

/// The recipe in a post caption written the usual way (sections with "- 200g yogurt" lines), read
/// without the AI: ingredient lines become catalog ingredients, a method section becomes the steps and,
/// when the post has no method, its notes do. Nothing is invented. Null when the caption has fewer than
/// two ingredient lines, so it is not a list the app can read.
Recipe? recipeFromCaption(String caption, IngredientCatalog catalog) {
  final lines = cleanCaption(caption).split('\n');
  String? title;
  int? servings;
  final ingredients = <RecipeIngredient>[];
  final steps = <String>[];
  final notes = <String>[];
  var section = _Section.unknown;

  for (final raw in lines) {
    final line = raw.replaceAll(_emoji, '').trim();
    if (line.isEmpty) continue;
    servings ??= int.tryParse(
      _servings.firstMatch(line)?.group(1) ??
          _servings.firstMatch(line)?.group(2) ??
          '',
    );
    final bullet = _bullet.matchAsPrefix(line);
    if (bullet == null) {
      // A heading names the section the next lines belong to.
      if (line.split(RegExp(r'\s+')).length <= 5) {
        section = _methodHeader.hasMatch(line)
            ? _Section.method
            : _otherHeader.hasMatch(line)
            ? _Section.other
            : _ingredientHeader.hasMatch(line)
            ? _Section.ingredients
            : _Section.unknown;
      }
      if (title == null && _looksLikeTitle(line)) {
        title = line.replaceAll(RegExp(r'[!:.]+$'), '').trim();
      }
      continue;
    }
    final body = line.substring(bullet.end).trim();
    if (body.isEmpty) continue;
    switch (section) {
      case _Section.method:
        steps.add(body);
      case _Section.other:
        notes.add(body);
      case _Section.ingredients || _Section.unknown:
        if (_looksLikeIngredient(body)) {
          ingredients.add(ingredientFromCaptionLine(body, catalog));
        } else {
          notes.add(body);
        }
    }
  }
  if (ingredients.length < 2) return null;
  return Recipe(
    id: 'user_${DateTime.now().microsecondsSinceEpoch}',
    titleHe: title ?? '',
    ingredients: ingredients,
    steps: [
      for (final s in steps.isEmpty ? notes : steps) RecipeStep(textHe: s),
    ],
    totalMinutes: 30,
    servings: (servings ?? 2).clamp(1, 24),
    isUserCreated: true,
  );
}

enum _Section { unknown, ingredients, method, other }

final _promo = RegExp(
  r'comment|link|bio|offer|follow|send|cookbook|purchase|deal|subscribe|dm\b|save this|share|calorie|protein:|macros|תגובה|קישור|ביו',
  caseSensitive: false,
);

bool _looksLikeTitle(String line) {
  final words = line.split(RegExp(r'\s+'));
  return words.length >= 2 &&
      words.length <= 9 &&
      !_promo.hasMatch(line) &&
      !RegExp(r'^\d').hasMatch(line) &&
      !line.contains('|');
}

bool _looksLikeIngredient(String body) {
  final noParens = body.replaceAll(RegExp(r'\([^)]*\)?'), '').trim();
  final first = noParens
      .replaceFirst(RegExp(r'^optional\s+', caseSensitive: false), '')
      .split(RegExp(r'\s+'))
      .first;
  if (RegExp(r'^\d').hasMatch(first) || normalizeUnit(first) != null) {
    return true;
  }
  return noParens.split(RegExp(r'\s+')).length <= 4;
}

const _aliases = <String, String>{
  'yoghurt': 'yogurt',
  'mayo': 'mayonnaise',
  'pepper': 'black pepper',
  'scallion': 'green onion',
  'spring onion': 'green onion',
  'chilli': 'chili pepper',
  'aubergine': 'eggplant',
  'courgette': 'zucchini',
  'capsicum': 'bell pepper',
  'coriander': 'cilantro',
};

/// One caption ingredient line ("720g diced and optional peeled potatoes") as a recipe ingredient.
/// The name is matched to the catalog only by an exact English name, so a near miss never turns into a
/// wrong ingredient; anything else keeps its own (cleaned) name.
RecipeIngredient ingredientFromCaptionLine(
  String line,
  IngredientCatalog catalog,
) {
  var text = line
      .replaceAll(RegExp(r'\([^)]*\)?'), ' ')
      .replaceAllMapped(
        RegExp(r'(\d+(?:[.,]\d+)?)\s*[-–]\s*\d+(?:[.,]\d+)?'),
        (m) => m.group(1)!,
      )
      .trim();
  final optional = RegExp(r'^optional\b', caseSensitive: false).hasMatch(text);
  text = text.replaceFirst(RegExp(r'^optional\s*', caseSensitive: false), '');
  final m = RegExp(
    r'^(\d+(?:[.,/]\d+)?)?\s*([^\s\d]*)\s*(.*)$',
  ).firstMatch(text)!;
  double? quantity;
  final number = m.group(1)?.replaceAll(',', '.');
  if (number != null) {
    final parts = number.split('/');
    quantity = parts.length == 2
        ? (double.tryParse(parts[0]) ?? 0) / (double.tryParse(parts[1]) ?? 1)
        : double.tryParse(number);
  }
  var unit = normalizeUnit(m.group(2));
  var name = unit == null ? '${m.group(2)} ${m.group(3)}' : m.group(3)!;
  name = name.split(',').first.replaceFirst(RegExp(r'^of\s+'), '').trim();
  if (quantity != null && quantity <= 0) quantity = null;
  return RecipeIngredient(
    ingredientId: _matchExact(name, catalog) ?? 'custom:${_plainName(name)}',
    quantity: quantity,
    unit: unit,
    optional: optional,
  );
}

const _descriptors = {
  'diced',
  'chopped',
  'minced',
  'sliced',
  'grated',
  'shredded',
  'beaten',
  'peeled',
  'optional',
  'and',
  'or',
  'fresh',
  'low',
  'fat',
  'light',
  'lean',
  'medium',
  'large',
  'small',
  'shortcut',
  'reduced',
  'finely',
  'roughly',
  'crushed',
  'cooked',
  'raw',
  'boneless',
  'skinless',
  'for',
  'sweetness',
  'to',
  'taste',
  'the',
  'a',
  'an',
  'of',
  'cubed',
  'halved',
  'softened',
  'melted',
  'frozen',
  'ground',
  'whole',
  'extra',
  'virgin',
  'protein',
  '0%',
  'brand:',
  'organic',
};

String _plainName(String name) {
  final words = name
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty && !_descriptors.contains(w))
      .toList();
  return words.isEmpty ? name.trim() : words.join(' ');
}

String _singular(String w) {
  if (w.endsWith('oes')) return w.substring(0, w.length - 2);
  if (w.endsWith('ies')) return '${w.substring(0, w.length - 3)}y';
  if (w.endsWith('s') && !w.endsWith('ss')) return w.substring(0, w.length - 1);
  return w;
}

/// The catalog id whose English name is exactly a run of words in [name], preferring the longest run
/// ("bell pepper" over "pepper"). Null when none is.
String? _matchExact(String name, IngredientCatalog catalog) {
  final byName = <String, String>{
    for (final i in catalog.all) i.nameEn.toLowerCase(): i.id,
  };
  final words = name
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z\s%-]'), ' ')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  for (var len = words.length; len >= 1; len--) {
    for (var start = words.length - len; start >= 0; start--) {
      final run = words.sublist(start, start + len);
      for (final phrase in {
        run.join(' '),
        [...run.take(len - 1), _singular(run.last)].join(' '),
      }) {
        final id = byName[_aliases[phrase] ?? phrase];
        if (id != null) return id;
      }
    }
  }
  return null;
}

final _latin = RegExp('[A-Za-z]');
final _hebrewLetter = RegExp(r'[֐-׿]');

/// Whether [text] is written in another language and should be translated for the app.
bool needsHebrew(String text) =>
    _latin.hasMatch(text) && !_hebrewLetter.hasMatch(text);

/// [recipe] with every text found in [hebrew] (original to translation) replaced by its translation:
/// the title, the steps and the names of ingredients that are not in the catalog.
Recipe translateRecipe(Recipe recipe, Map<String, String> hebrew) {
  String tr(String s) {
    final t = hebrew[s]?.trim();
    return t == null || t.isEmpty ? s : t;
  }

  return Recipe(
    id: recipe.id,
    titleHe: tr(recipe.titleHe),
    ingredients: [
      for (final i in recipe.ingredients)
        i.ingredientId.startsWith('custom:')
            ? RecipeIngredient(
                ingredientId: 'custom:${tr(i.ingredientId.substring(7))}',
                quantity: i.quantity,
                unit: i.unit,
                optional: i.optional,
              )
            : i,
    ],
    steps: [for (final s in recipe.steps) RecipeStep(textHe: tr(s.textHe))],
    totalMinutes: recipe.totalMinutes,
    servings: recipe.servings,
    isUserCreated: true,
    sourceUrl: recipe.sourceUrl,
  );
}

/// A recipe site's recipe ([recipeJsonFromHtml]) with its ingredient lines read like caption lines, so
/// they are matched to the catalog exactly instead of by the AI. Null when it has no ingredients.
Recipe? recipeFromPageJson(
  Map<String, dynamic> json,
  IngredientCatalog catalog,
) {
  final ingredients = [
    for (final line in (json['ingredients'] as List? ?? const []))
      if (line is String && line.trim().isNotEmpty)
        ingredientFromCaptionLine(line, catalog),
  ];
  if (ingredients.isEmpty) return null;
  return Recipe(
    id: 'user_${DateTime.now().microsecondsSinceEpoch}',
    titleHe: (json['title'] as String?) ?? '',
    ingredients: ingredients,
    steps: [
      for (final s in (json['steps'] as List? ?? const []))
        if (s is String && s.trim().isNotEmpty) RecipeStep(textHe: s.trim()),
    ],
    totalMinutes: ((json['minutes'] as num?)?.toInt() ?? 30).clamp(1, 600),
    servings: ((json['servings'] as num?)?.toInt() ?? 2).clamp(1, 24),
    isUserCreated: true,
  );
}
