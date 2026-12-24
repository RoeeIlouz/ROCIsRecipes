import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/core/config/router.dart';
import 'package:rocis_recipes/features/catalog/ingredient.dart';
import 'package:rocis_recipes/features/catalog/ingredient_catalog.dart';
import 'package:rocis_recipes/features/share/caption_recipe.dart';
import 'package:rocis_recipes/features/share/shared_recipe.dart';

import '../helpers/test_env.dart';

/// The caption of a real Instagram reel, exactly as its page gives it to an app that is not logged in.
final _caption = File(
  'test/fixtures/instagram_burrito_caption.txt',
).readAsStringSync();

final _catalog = IngredientCatalog([
  for (final (id, en) in const [
    ('potato', 'Potato'),
    ('sweet_potato', 'Sweet potato'),
    ('paprika', 'Paprika'),
    ('smoked_paprika', 'Smoked paprika'),
    ('salt', 'Salt'),
    ('pepper', 'Black pepper'),
    ('bell_pepper', 'Bell pepper'),
    ('olive_oil', 'Olive oil'),
    ('bacon', 'Bacon'),
    ('onion', 'Onion'),
    ('green_onion', 'Green onion'),
    ('egg', 'Egg'),
    ('eggplant', 'Eggplant'),
    ('butter', 'Butter'),
    ('peanut_butter', 'Peanut butter'),
    ('yogurt', 'Yogurt'),
    ('mayonnaise', 'Mayonnaise'),
    ('sriracha', 'Sriracha'),
    ('water', 'Water'),
    ('honey', 'Honey'),
    ('tortilla', 'Tortilla'),
  ])
    Ingredient(id: id, nameHe: 'he_$id', nameEn: en, category: 'pantry'),
]);

String _page(String caption) {
  const esc = HtmlEscape(HtmlEscapeMode.attribute);
  final title = esc.convert('PROTEIN PREPPER on Instagram: "$caption"');
  final description = esc.convert(
    '121 likes, 0 comments - proteinprepper on November 22, 2026: "$caption". ',
  );
  return '<html><head>'
      '<meta property="og:title" content="$title" />'
      '<meta property="og:description" content="$description" />'
      '</head></html>';
}

void main() {
  final inner = cleanCaption(_caption);

  test('the page wrapper and hashtags are cleaned off', () {
    expect(inner, contains('COMMENT'));
    expect(inner, isNot(contains('121 likes')));
    expect(inner, isNot(contains('#mealprep')));
  });

  test('the caption is given to the app once, not twice', () {
    final text = pagePreviewText(_page(inner))!;
    expect('Crispy Potatoes'.allMatches(text).length, 1);
    expect(text, isNot(contains('121 likes')));
  });

  test('the real reel caption is read as written, nothing invented', () {
    final r = recipeFromCaption(_caption, _catalog)!;
    expect(r.titleHe, 'High Protein Loaded Breakfast Burritos');
    expect(r.servings, 6);
    final byId = {for (final i in r.ingredients) i.ingredientId: i};
    expect(byId.keys, [
      'potato',
      'smoked_paprika',
      'salt',
      'pepper',
      'olive_oil',
      'bacon',
      'bell_pepper',
      'onion',
      'custom:cooking spray',
      'egg',
      'butter',
      'yogurt',
      'mayonnaise',
      'sriracha',
      'water',
      'honey',
      'custom:cheddar',
      'tortilla',
    ]);
    expect(byId['potato']!.quantity, 720);
    expect(byId['potato']!.unit, 'g');
    expect(byId['smoked_paprika']!.unit, 'tsp');
    expect(byId['egg']!.quantity, 8);
    expect(byId['water']!.quantity, 20);
    expect(byId['water']!.unit, 'ml');
    expect(byId['honey']!.optional, isTrue);
    expect(byId['tortilla']!.quantity, 6);
    // The post has no method; its own notes become the steps and nothing else is added.
    expect(r.steps, hasLength(4));
    expect(r.steps.first.textHe, startsWith('toast in the pan'));
    expect(r.steps.map((s) => s.textHe).join(' '), isNot(contains('COMMENT')));
  });

  test('prose without a list is left to the AI', () {
    expect(
      recipeFromCaption('Best pasta ever! Boil it and add sauce.', _catalog),
      isNull,
    );
  });

  test('only foreign text is marked for translation', () {
    expect(needsHebrew('toast in the pan'), isTrue);
    expect(needsHebrew('מטגנים 5 דקות'), isFalse);
    expect(needsHebrew('720'), isFalse);
  });

  testWidgets('sharing the reel opens the recipe; the AI only translates text', (
    tester,
  ) async {
    final env = await TestEnv.create();
    const link = 'https://www.instagram.com/reel/DgDNGP6R2O3/';
    env.web.pages[link] = _page(inner);
    env.ai.translate = (lines) => [for (final l in lines) 'עב:$l'];
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final router = buildRouter(initialLocation: '/home');
    await tester.pumpWidget(env.wrapRouter(router));
    await tester.pumpAndSettle();
    router.push('/import-shared', extra: link);
    await tester.pumpAndSettle();

    // The AI never extracted the recipe; it only translated the title, steps and unknown names.
    expect(env.ai.lastText, isNull);
    expect(
      env.ai.lastTranslated,
      containsAll(['High Protein Loaded Breakfast Burritos']),
    );
    expect(
      find.text('עב:High Protein Loaded Breakfast Burritos'),
      findsOneWidget,
    );
  });

  testWidgets('pasting the reel link in the editor reads the caption too', (
    tester,
  ) async {
    final env = await TestEnv.create();
    const link = 'https://www.instagram.com/reel/DgDNGP6R2O3/?bqrl=x';
    env.web.pages[link] = _page(inner);
    env.ai.translate = (lines) => [for (final l in lines) 'עב:$l'];
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(env.wrapApp('/recipe-edit'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('editor_link_import')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('link_field')), link);
    await tester.tap(find.byKey(const Key('link_import_confirm')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('link_import_error')), findsNothing);
    expect(
      find.text('עב:High Protein Loaded Breakfast Burritos'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('editor_save')));
    await tester.pumpAndSettle();
    final saved = env.recipes.all.singleWhere((r) => r.isUserCreated);
    expect(saved.sourceUrl, link);
    expect(saved.ingredients, hasLength(18));
  });
}
