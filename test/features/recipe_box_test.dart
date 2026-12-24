import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/box/ui/recipe_box_screen.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';

import '../helpers/test_env.dart';

Recipe _r(String id, String title, {bool mine = false}) => Recipe(
  id: id,
  titleHe: title,
  ingredients: const [RecipeIngredient(ingredientId: 'egg')],
  steps: const [RecipeStep(textHe: 'מבשלים')],
  totalMinutes: 10,
  isUserCreated: mine,
);

final _recipes = [
  _r('omelette', 'חביתה'),
  _r('salad', 'סלט ירקות'),
  _r('mine', 'העוגה של סבתא', mine: true),
];

Future<TestEnv> _open(WidgetTester tester) async {
  final env = await TestEnv.create(recipes: _recipes);
  await env.settings.toggleFavorite('omelette');
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(env.wrapApp('/box'));
  await tester.pumpAndSettle();
  return env;
}

void main() {
  test('the box holds saved and own recipes, newest saved first', () async {
    final env = await TestEnv.create(recipes: _recipes);
    await env.settings.toggleFavorite('omelette');
    await env.settings.toggleFavorite('salad');
    expect(boxRecipes(env.recipes, env.settings).map((r) => r.id), [
      'salad',
      'omelette',
      'mine',
    ]);
    expect(
      boxRecipes(env.recipes, env.settings, query: 'סלט').map((r) => r.id),
      ['salad'],
    );
  });

  test('a recipe put in a collection is saved and filtered by it', () async {
    final env = await TestEnv.create(recipes: _recipes);
    await env.settings.addCollection('ערב');
    await env.settings.setInCollection('salad', 'ערב', true);
    expect(env.settings.isFavorite('salad'), isTrue);
    expect(
      boxRecipes(env.recipes, env.settings, collection: 'ערב').map((r) => r.id),
      ['salad'],
    );
    await env.settings.deleteCollection('ערב');
    expect(env.settings.collections, isEmpty);
    expect(env.settings.isFavorite('salad'), isTrue);
  });

  testWidgets('the app opens on the recipe box with saved recipes', (
    tester,
  ) async {
    await _open(tester);
    expect(find.byKey(const Key('box_recipe_omelette')), findsOneWidget);
    expect(find.byKey(const Key('box_recipe_mine')), findsOneWidget);
    expect(find.byKey(const Key('box_recipe_salad')), findsNothing);
  });

  testWidgets('search narrows the box and a tile opens the recipe', (
    tester,
  ) async {
    await _open(tester);
    await tester.enterText(find.byKey(const Key('box_search')), 'עוגה');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('box_recipe_omelette')), findsNothing);
    await tester.tap(find.byKey(const Key('box_recipe_mine')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('collections_button')), findsOneWidget);
  });

  testWidgets('a collection made from a recipe shows as a chip that filters', (
    tester,
  ) async {
    final env = await _open(tester);
    await tester.tap(find.byKey(const Key('box_recipe_omelette')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('collections_button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('collection_new')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('box_collection_name')),
      'בוקר',
    );
    await tester.tap(find.byKey(const Key('box_collection_create')));
    await tester.pumpAndSettle();
    expect(env.settings.collectionsOf('omelette'), {'בוקר'});

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('box_collection_בוקר')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('box_recipe_omelette')), findsOneWidget);
    expect(find.byKey(const Key('box_recipe_mine')), findsNothing);
  });

  testWidgets('a recipe with a source shows a link that opens it', (
    tester,
  ) async {
    final env = await TestEnv.create(
      recipes: [
        _r(
          'mine',
          'העוגה של סבתא',
          mine: true,
        ).withSourceUrl('https://example.com/cake'),
      ],
    );
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(env.wrapApp('/recipe/mine'));
    await tester.pumpAndSettle();
    expect(find.textContaining('example.com'), findsOneWidget);
    await tester.tap(find.byKey(const Key('recipe_source_link')));
    expect(env.launched.single.toString(), 'https://example.com/cake');
  });
}
