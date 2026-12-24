import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';
import 'package:rocis_recipes/features/prices/price_snapshot.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';

import '../helpers/test_env.dart';

Recipe _recipe(String id, List<String> ingredients) => Recipe(
  id: id,
  titleHe: 'מנה $id',
  ingredients: [
    for (final ing in ingredients) RecipeIngredient(ingredientId: ing),
  ],
  steps: const [RecipeStep(textHe: 'מבשלים')],
  totalMinutes: 20,
);

const _store = PriceStore(
  id: 's1',
  chainId: 'alpha',
  name: 'Alpha',
  address: '1 St',
  lat: 32.0,
  lng: 34.8,
  prices: {'egg': 10, 'milk': 8},
);

Future<TestEnv> _createEnv({
  required List<Recipe> recipes,
  required List<String?> plan,
  int? budget,
}) async {
  final env = await TestEnv.create(
    recipes: recipes,
    snapshot: PriceSnapshot(
      generatedAt: DateTime.now(),
      chains: const [PriceChain(id: 'alpha', nameHe: 'אלפא', nameEn: 'Alpha')],
      stores: const [_store],
    ),
  );
  env.nearby.setManual(const UserLocation(lat: 32.0, lng: 34.8), 'תל אביב');
  if (budget != null) await env.settings.setWeeklyBudget(budget);
  await env.settings.setWeekPlan(plan);
  return env;
}

void main() {
  Future<void> pumpHome(WidgetTester tester, TestEnv env) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(env.wrapApp('/home'));
    await tester.pumpAndSettle();
  }

  testWidgets('home week card hides the budget line when nothing to buy is priced', (tester) async {
    final env = await _createEnv(
      recipes: [_recipe('unpriced_only', ['caviar', 'truffle'])],
      plan: const ['unpriced_only', null, null, null, null, null, null],
      budget: 100,
    );
    await pumpHome(tester, env);

    expect(find.byKey(const Key('home_week_card')), findsOneWidget);
    expect(find.byKey(const Key('home_week_bar')), findsNothing);
  });

  testWidgets('home week card shows the budget line when items are priced', (tester) async {
    final env = await _createEnv(
      recipes: [_recipe('priced', ['egg', 'milk'])],
      plan: const ['priced', null, null, null, null, null, null],
      budget: 100,
    );
    await pumpHome(tester, env);

    expect(find.byKey(const Key('home_week_bar')), findsOneWidget);
  });
}
