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
  testWidgets(
    'shows plan_total_unknown with no plan_total and no budget progress when total is 0 and unpriced > 0',
    (tester) async {
      final recipes = [
        _recipe('unpriced_only', ['caviar', 'truffle']),
      ];
      final env = await _createEnv(
        recipes: recipes,
        plan: const ['unpriced_only', null, null, null, null, null, null],
        budget: 100,
      );
      tester.view.physicalSize = const Size(900, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(env.wrapApp('/plan'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('plan_total_unknown')), findsOneWidget);
      expect(find.byKey(const Key('plan_total')), findsNothing);
      expect(find.byKey(const Key('plan_total_label')), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsNothing);
    },
  );

  testWidgets(
    'shows planTotalPartial label when total > 0 and some ingredients are unpriced',
    (tester) async {
      final recipes = [
        _recipe('mixed', ['egg', 'caviar', 'truffle']),
      ];
      final env = await _createEnv(
        recipes: recipes,
        plan: const ['mixed', null, null, null, null, null, null],
        budget: 100,
      );
      tester.view.physicalSize = const Size(900, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(env.wrapApp('/plan'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('plan_total_unknown')), findsNothing);
      expect(find.byKey(const Key('plan_total')), findsOneWidget);
      final label = tester.widget<Text>(
        find.byKey(const Key('plan_total_label')),
      );
      expect(label.data, 'לקנייה השבוע, בלי 2 פריטים שאין להם מחיר');
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    },
  );
}
