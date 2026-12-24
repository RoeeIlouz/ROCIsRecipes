import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/prices/area_search.dart';
import 'package:rocis_recipes/features/prices/price_snapshot.dart';
import 'package:rocis_recipes/features/shopping/shopping_item.dart';
import 'package:rocis_recipes/features/shopping/ui/shopping_screen.dart';

import '../../helpers/test_env.dart';

PriceStore _store({
  required String id,
  required String name,
  required String address,
}) => PriceStore(
  id: id,
  chainId: 'alpha',
  name: name,
  address: address,
  lat: 32.08,
  lng: 34.78,
  prices: const {'egg': 12.0},
);

void main() {
  final dizengoff = _store(
    id: 'tlv_diz',
    name: 'סניף מרכז',
    address: 'דיזנגוף 65, תל אביב-יפו',
  );
  final ashkelon = _store(
    id: 'ash_herzl',
    name: 'סניף דרום',
    address: 'הרצל 33, אשקלון',
  );
  final petahTikva = _store(
    id: 'pt_main',
    name: 'סניף אם המושבות',
    address: 'רוטשילד 10, פתח תקווה',
  );
  final beBranch = _store(
    id: 'be_diz',
    name: 'BE דיזנגוף סנטר',
    address: 'דיזנגוף 50, תל אביב',
  );

  group('skeletons', () {
    test('latinSkeleton and hebrewSkeleton align transliterated consonants', () {
      expect(latinSkeleton('Dizengoff'), 'dzngp');
      expect(latinSkeleton('dizengof'), 'dzngp');
      expect(hebrewSkeleton('דיזנגוף'), 'dzngp');
      expect(hebrewSkeleton('תקווה'), 'tkv');
      expect(latinSkeleton('Tel Aviv'), 'tlv');
      expect(hebrewSkeleton('תל אביב'), 'tlv');
    });
  });

  group('storeMatchesArea', () {
    test('matches Hebrew address with Latin transliterations', () {
      expect(storeMatchesArea(dizengoff, 'Dizengoff'), isTrue);
      expect(storeMatchesArea(dizengoff, 'dizengof'), isTrue);
      expect(storeMatchesArea(dizengoff, 'Tel Aviv'), isTrue);
    });

    test('does not match unrelated store for Dizengoff', () {
      expect(storeMatchesArea(ashkelon, 'Dizengoff'), isFalse);
    });

    test('matches Ashkelon store for Ashkelon query', () {
      expect(storeMatchesArea(ashkelon, 'Ashkelon'), isTrue);
      expect(storeMatchesArea(dizengoff, 'Ashkelon'), isFalse);
    });

    test('matches Petah Tikva address with double-vav consonant', () {
      expect(storeMatchesArea(petahTikva, 'Petah Tikva'), isTrue);
      expect(storeMatchesArea(dizengoff, 'Petah Tikva'), isFalse);
    });

    test('still matches Hebrew substring queries', () {
      expect(storeMatchesArea(dizengoff, 'דיזנגוף'), isTrue);
      expect(storeMatchesArea(ashkelon, 'דיזנגוף'), isFalse);
    });

    test('ignores transliteration queries with fewer than 3 consonants', () {
      expect(storeMatchesArea(dizengoff, 'ab'), isFalse);
      expect(storeMatchesArea(ashkelon, 'ab'), isFalse);
    });

    test('matches Latin branch name via case-insensitive plain contains', () {
      expect(storeMatchesArea(beBranch, 'be'), isTrue);
      expect(storeMatchesArea(dizengoff, 'be'), isFalse);
    });

    test('empty or whitespace query never matches', () {
      expect(storeMatchesArea(dizengoff, ''), isFalse);
      expect(storeMatchesArea(dizengoff, '   '), isFalse);
    });
  });

  testWidgets('area picker matches Hebrew address when searching in Latin', (
    tester,
  ) async {
    final env = await TestEnv.create(
      snapshot: PriceSnapshot(
        generatedAt: DateTime.now(),
        chains: const [
          PriceChain(id: 'alpha', nameHe: 'אלפא', nameEn: 'Alpha'),
        ],
        stores: [dizengoff, ashkelon],
      ),
    );
    await env.shopping.add(
      const ShoppingItem(id: 'a', ingredientId: 'egg', label: 'ביצה'),
    );
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(env.wrap(const ShoppingScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('choose_area_button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('area_search')), 'Dizengoff');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('area_tile_tlv_diz')), findsOneWidget);
    expect(find.byKey(const Key('area_tile_ash_herzl')), findsNothing);
    expect(find.byKey(const Key('area_empty')), findsNothing);
  });
}
