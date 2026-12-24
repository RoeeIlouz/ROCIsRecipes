import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/plan/week_planner.dart';
import 'package:rocis_recipes/features/prices/price_snapshot.dart';
import 'package:rocis_recipes/features/recipes/appliance.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';

Recipe _recipe(String id, List<String> ingredients, {int minutes = 20}) =>
    Recipe(
      id: id,
      titleHe: 'מנה $id',
      ingredients: [
        for (final ing in ingredients) RecipeIngredient(ingredientId: ing),
      ],
      steps: const [RecipeStep(textHe: 'x')],
      totalMinutes: minutes,
    );

const _oddStore = PriceStore(
  id: 's_odd',
  chainId: 'alpha',
  name: 'Alpha',
  address: '1 St',
  lat: 32.0,
  lng: 34.8,
  prices: {'egg': 10, 'milk': 8, 'tomato': 20},
);

const _evenStore = PriceStore(
  id: 's_even',
  chainId: 'alpha',
  name: 'Alpha',
  address: '1 St',
  lat: 32.0,
  lng: 34.8,
  prices: {'egg': 10, 'milk': 8, 'tomato': 20, 'cucumber': 6},
);

const _emptyStore = PriceStore(
  id: 's_empty',
  chainId: 'alpha',
  name: 'Alpha',
  address: '1 St',
  lat: 32.0,
  lng: 34.8,
  prices: {},
);

void main() {
  group('unpricedEstimate', () {
    test('returns median for odd price count', () {
      expect(unpricedEstimate(_oddStore), 10);
    });

    test('returns median for even price count', () {
      expect(unpricedEstimate(_evenStore), 9);
    });

    test('returns 0 for null or empty store', () {
      expect(unpricedEstimate(null), 0);
      expect(unpricedEstimate(_emptyStore), 0);
    });
  });

  group('generateWeekPlan with unpriced ingredients', () {
    test(
      'prefers priced dishes and keeps estimated spend (priced + unpriced*median) within budget',
      () {
        final recipes = [
          _recipe('priced_egg', ['egg']), // 10
          _recipe('priced_milk', ['milk']), // 8
          _recipe('priced_tomato', ['tomato']), // 20
          _recipe('unpriced_caviar', ['caviar']), // est 10
          _recipe('unpriced_truffle', ['truffle']), // est 10
          _recipe('unpriced_pair', ['caviar', 'saffron']), // est 20
        ];
        const budget = 20.0;
        const pantry = <String>{'salt'};
        const staples = <String>{'salt'};

        final plan = generateWeekPlan(
          recipes: recipes,
          pantryIds: pantry,
          stapleIds: staples,
          appliances: const {Appliance.stovetop},
          maxMinutes: 60,
          store: _oddStore,
          budget: budget,
          days: 4,
          seed: 0,
        );

        final chosen = plan.whereType<String>().toList();
        expect(chosen, containsAll(['priced_milk', 'priced_egg']));
        expect(chosen, isNot(contains('unpriced_caviar')));
        expect(chosen, isNot(contains('unpriced_truffle')));

        final summary = summarizePlan(
          plan,
          recipes,
          pantryIds: pantry,
          stapleIds: staples,
          store: _oddStore,
        );
        final estimatedSpend =
            summary.total + summary.unpriced * unpricedEstimate(_oddStore);
        expect(estimatedSpend, lessThanOrEqualTo(budget));
      },
    );

    test(
      'counts each distinct unpriced bought ingredient at median against budget',
      () {
        final recipes = [
          _recipe('u1', ['caviar']), // est 10
          _recipe('u2', ['truffle']), // est 10
          _recipe('u3', ['saffron']), // est 10
        ];
        const budget = 25.0;

        final plan = generateWeekPlan(
          recipes: recipes,
          pantryIds: const {},
          stapleIds: const {},
          appliances: const {Appliance.stovetop},
          maxMinutes: 60,
          store: _oddStore,
          budget: budget,
          days: 3,
          seed: 0,
        );

        final chosen = plan.whereType<String>().toList();
        expect(chosen, hasLength(2));
        expect(plan[2], isNull);

        final summary = summarizePlan(
          plan,
          recipes,
          pantryIds: const {},
          stapleIds: const {},
          store: _oddStore,
        );
        final estimatedSpend =
            summary.total + summary.unpriced * unpricedEstimate(_oddStore);
        expect(estimatedSpend, 20.0);
        expect(estimatedSpend, lessThanOrEqualTo(budget));
      },
    );

    test('leaves unpriced-only dishes out when budget is below median', () {
      final recipes = [
        _recipe('unpriced_caviar', ['caviar']), // est 10
        _recipe('unpriced_truffle', ['truffle']), // est 10
      ];

      final plan = generateWeekPlan(
        recipes: recipes,
        pantryIds: const {},
        stapleIds: const {},
        appliances: const {Appliance.stovetop},
        maxMinutes: 60,
        store: _oddStore,
        budget: 9.0,
        days: 2,
        seed: 0,
      );

      expect(plan, [null, null]);
    });
  });
}
