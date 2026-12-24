import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';
import 'package:rocis_recipes/features/prices/price_snapshot.dart';
import 'package:rocis_recipes/features/shopping/shopping_item.dart';
import 'package:rocis_recipes/features/shopping/ui/shopping_screen.dart';
import 'package:rocis_recipes/l10n/app_localizations_he.dart';

import '../../helpers/test_env.dart';

const _store = PriceStore(
  id: 's1',
  chainId: 'alpha',
  name: 'אלפא מרכז',
  address: 'דיזנגוף 65, תל אביב-יפו',
  lat: 32.08,
  lng: 34.78,
  prices: {'egg': 12.0, 'milk': 6.5},
);

PriceSnapshot _snapshot() => PriceSnapshot(
  generatedAt: DateTime.now(),
  chains: const [PriceChain(id: 'alpha', nameHe: 'אלפא', nameEn: 'Alpha')],
  stores: const [_store],
);

const _manualPoint = UserLocation(lat: 31.67, lng: 34.57);
const _gpsPoint = UserLocation(lat: 32.0853, lng: 34.7818);

void main() {
  final l10n = AppLocalizationsHe();

  testWidgets(
    'StoresScreen switches use-location label after setting a location and refreshes on tap',
    (tester) async {
      final env = await TestEnv.create(
        snapshot: _snapshot(),
        location: FakeLocationProvider(location: _gpsPoint),
      );
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(env.wrapApp('/stores'));
      await tester.pumpAndSettle();

      final button = find.byKey(const Key('stores_use_location'));
      expect(button, findsOneWidget);
      expect(
        find.descendant(of: button, matching: find.text(l10n.useMyLocation)),
        findsOneWidget,
      );

      env.nearby.setManual(_manualPoint, 'הרצל 33, אשקלון');
      await tester.pumpAndSettle();

      expect(button, findsOneWidget);
      expect(
        find.descendant(
          of: button,
          matching: find.text('עדכון למיקום הנוכחי שלי'),
        ),
        findsOneWidget,
      );
      expect(env.nearby.manualLabel, 'הרצל 33, אשקלון');

      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(env.nearby.location, isNotNull);
      expect(env.nearby.location!.lat, _gpsPoint.lat);
      expect(env.nearby.location!.lng, _gpsPoint.lng);
      expect(env.nearby.manualLabel, isNull);
      expect(button, findsOneWidget);
      expect(
        find.descendant(
          of: button,
          matching: find.text(l10n.refreshMyLocation),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ShoppingScreen keeps use_location_button visible after a location is set and refreshes on tap',
    (tester) async {
      final env = await TestEnv.create(
        snapshot: _snapshot(),
        location: FakeLocationProvider(location: _gpsPoint),
      );
      await env.shopping.add(
        const ShoppingItem(id: 'a', ingredientId: 'egg', label: 'ביצה'),
      );
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(env.wrap(const ShoppingScreen()));
      await tester.pumpAndSettle();

      final button = find.byKey(const Key('use_location_button'));
      expect(button, findsOneWidget);
      expect(
        find.descendant(of: button, matching: find.text(l10n.useMyLocation)),
        findsOneWidget,
      );

      env.nearby.setManual(_manualPoint, 'הרצל 33, אשקלון');
      await tester.pumpAndSettle();

      expect(button, findsOneWidget);
      expect(
        find.descendant(
          of: button,
          matching: find.text(l10n.refreshMyLocation),
        ),
        findsOneWidget,
      );

      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(button, findsOneWidget);
      expect(env.nearby.location, isNotNull);
      expect(env.nearby.location!.lat, _gpsPoint.lat);
      expect(env.nearby.location!.lng, _gpsPoint.lng);
      expect(env.nearby.manualLabel, isNull);
    },
  );
}
