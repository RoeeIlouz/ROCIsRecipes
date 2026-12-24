import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/ai/recipe_draft.dart';

import '../helpers/test_env.dart';

void main() {
  group('reading a batch translation', () {
    test('a JSON list of the right length is used line by line', () {
      expect(hebrewLinesFromReply('{"lines": ["כותרת", "שלב ראשון"]}', 2), [
        'כותרת',
        'שלב ראשון',
      ]);
    });

    test('an English echo is not taken as a translation', () {
      expect(hebrewLinesFromReply('{"lines": ["Burritos", "שלב ראשון"]}', 2), [
        null,
        'שלב ראשון',
      ]);
    });

    test('a list of the wrong length is trusted only by its numbers', () {
      expect(
        hebrewLinesFromReply('{"lines": ["1. כותרת", "3. שלב שלישי"]}', 3),
        ['כותרת', null, 'שלב שלישי'],
      );
      expect(hebrewLinesFromReply('{"lines": ["כותרת"]}', 3), [
        null,
        null,
        null,
      ]);
    });

    test('plain numbered lines are read when the model skips the JSON', () {
      expect(hebrewLinesFromReply('Here you go:\n1. כותרת\n2) שלב ראשון', 2), [
        'כותרת',
        'שלב ראשון',
      ]);
    });

    test('a recipe-shaped answer gives nothing, so lines are retried', () {
      expect(
        hebrewLinesFromReply(
          '{"title": "x", "ingredients": [], "steps": []}',
          2,
        ),
        [null, null],
      );
    });
  });

  group('reading a single-line translation', () {
    test('JSON, other key names and bare text all work', () {
      expect(hebrewFromReply('{"hebrew": "מטגנים במחבת"}'), 'מטגנים במחבת');
      expect(hebrewFromReply('{"translation": "מטגנים"}'), 'מטגנים');
      expect(hebrewFromReply('"מטגנים במחבת"'), 'מטגנים במחבת');
      expect(hebrewFromReply('{"hebrew": "toast in the pan"}'), isNull);
    });
  });

  testWidgets('text the AI left untranslated is pointed out', (tester) async {
    final env = await TestEnv.create();
    env.web.html = '''
<html><head><script type="application/ld+json">{"@type":"Recipe","name":"Simple omelette",
"recipeIngredient":["2 eggs","salt"],"recipeInstructions":"Beat the eggs and fry"}</script></head></html>
''';
    // The model translated the title but not the step.
    env.ai.translate = (lines) => [
      for (final l in lines) l == 'Simple omelette' ? 'חביתה פשוטה' : l,
    ];
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(env.wrapApp('/recipe-edit'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('editor_link_import')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('link_field')),
      'https://example.com/omelette',
    );
    await tester.tap(find.byKey(const Key('link_import_confirm')));
    await tester.pumpAndSettle();

    expect(find.text('חביתה פשוטה'), findsOneWidget);
    expect(
      find.text('חלק מהטקסט לא תורגם ונשאר בשפת המקור. אפשר לערוך אותו.'),
      findsOneWidget,
    );
  });
}
