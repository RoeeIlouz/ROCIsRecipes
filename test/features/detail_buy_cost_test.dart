import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:rocis_recipes/features/pantry/pantry_item.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';
import 'package:rocis_recipes/features/prices/price_snapshot.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';

import '../helpers/test_env.dart';

const _store = PriceStore(
  id: 'a1',
  chainId: 'alpha',
  name: 'Alpha',
  address: '1 St',
  lat: 32.01,
  lng: 34.8,
  prices: {'egg': 14.9, 'milk': 10.0},
);

const _dish = Recipe(
  id: 'omelette',
  titleHe: 'חביתה',
  servings: 2,
  ingredients: [
    RecipeIngredient(ingredientId: 'egg'),
    RecipeIngredient(ingredientId: 'milk'),
  ],
  steps: [RecipeStep(textHe: 'טורפים')],
  totalMinutes: 10,
);

Future<TestEnv> _env({
  bool withStore = true,
  bool resolveStore = true,
  List<String> pantryIds = const [],
}) async {
  final env = await TestEnv.create(
    recipes: const [_dish],
    snapshot: withStore
        ? PriceSnapshot(
            generatedAt: DateTime.now(),
            chains: const [
              PriceChain(id: 'alpha', nameHe: 'אלפא', nameEn: 'Alpha'),
            ],
            stores: const [_store],
          )
        : null,
  );
  if (resolveStore) {
    env.nearby.setManual(const UserLocation(lat: 32.0, lng: 34.8), 'here');
  }
  for (final id in pantryIds) {
    await env.pantry.upsert(PantryItem(ingredientId: id));
  }
  return env;
}

void main() {
  testWidgets(
    'shows detail_buy_cost chip formatted with buyCost when missing ingredients are priced',
    (tester) async {
      final env = await _env();
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(env.wrapApp('/recipe/omelette'));
      await tester.pumpAndSettle();

      final chipFinder = find.byKey(const Key('detail_buy_cost'));
      expect(chipFinder, findsOneWidget);
      final chip = tester.widget<Chip>(chipFinder);
      final expectedAmount = NumberFormat.currency(
        locale: 'he',
        symbol: '₪',
        decimalDigits: 2,
      ).format(24.9);
      final label = (chip.label as Text).data;
      expect(label, 'כ-$expectedAmount לקנייה');
      expect(label, allOf(contains('24.90'), contains('₪')));
    },
  );

  testWidgets('detail_buy_cost reflects only the still-missing ingredients', (
    tester,
  ) async {
    final env = await _env(pantryIds: const ['egg']);
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(env.wrapApp('/recipe/omelette'));
    await tester.pumpAndSettle();

    final chip = tester.widget<Chip>(find.byKey(const Key('detail_buy_cost')));
    final expectedAmount = NumberFormat.currency(
      locale: 'he',
      symbol: '₪',
      decimalDigits: 2,
    ).format(10.0);
    expect((chip.label as Text).data, 'כ-$expectedAmount לקנייה');
  });

  testWidgets('hides detail_buy_cost when nothing is missing', (tester) async {
    final env = await _env(pantryIds: const ['egg', 'milk']);
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(env.wrapApp('/recipe/omelette'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('detail_buy_cost')), findsNothing);
  });

  testWidgets('hides detail_buy_cost when no store is resolved', (
    tester,
  ) async {
    final env = await _env(resolveStore: false);
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(env.wrapApp('/recipe/omelette'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('detail_buy_cost')), findsNothing);
  });
}
