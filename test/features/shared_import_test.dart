import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/core/config/router.dart';
import 'package:rocis_recipes/features/share/shared_recipe.dart';

import '../helpers/test_env.dart';

const _recipePage = '''
<html><head><script type="application/ld+json">{"@type":"Recipe","name":"חביתה ביתית",
"recipeIngredient":["2 ביצים","מלח"],"recipeInstructions":"טורפים ומטגנים"}</script></head></html>
''';

const _instagramPage = '''
<html><head>
<meta property="og:title" content="Chef on Instagram" />
<meta property="og:description" content="120 likes - chef: &quot;Omelette! 2 eggs, salt. Beat and fry.&quot;" />
</head></html>
''';

const _aiRecipe = {
  'title': 'חביתה מהפוסט',
  'ingredients': ['2 ביצים', 'מלח'],
  'steps': ['טורפים', 'מטגנים'],
};

Future<TestEnv> _share(WidgetTester tester, String text, {String? html}) async {
  final env = await TestEnv.create();
  env.web.html = html;
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final router = buildRouter(initialLocation: '/home');
  await tester.pumpWidget(env.wrapRouter(router));
  await tester.pumpAndSettle();
  router.push('/import-shared', extra: text);
  await tester.pumpAndSettle();
  return env;
}

void main() {
  group('reading a share', () {
    test('the link is found inside the shared sentence', () {
      expect(
        firstLinkIn(
          'Look at this! https://www.instagram.com/reel/abc/?igsh=x).',
        ).toString(),
        'https://www.instagram.com/reel/abc/?igsh=x',
      );
      expect(firstLinkIn('no link here'), isNull);
    });

    test('the page preview carries the caption, entities decoded', () {
      expect(
        pagePreviewText(_instagramPage),
        'Chef on Instagram\nOmelette! 2 eggs, salt. Beat and fry.',
      );
      expect(pagePreviewText('<html></html>'), isNull);
    });

    test('the AI gets the shared words and the caption, without the link', () {
      expect(
        aiTextForShare('Try this https://x.com/p/1', 'Caption text'),
        'Try this\n\nCaption text',
      );
      expect(aiTextForShare('https://x.com/p/1', null), '');
    });
  });

  testWidgets('a shared recipe site opens the editor with its recipe', (
    tester,
  ) async {
    final env = await _share(
      tester,
      'https://example.com/omelette',
      html: _recipePage,
    );
    expect(env.web.lastUri.toString(), 'https://example.com/omelette');
    expect(find.text('חביתה ביתית'), findsOneWidget);
    expect(env.ai.lastText, isNull);
  });

  testWidgets('a saved import remembers the link it came from', (tester) async {
    final env = await _share(
      tester,
      'Great one https://example.com/omelette',
      html: _recipePage,
    );
    await tester.tap(find.byKey(const Key('editor_save')));
    await tester.pumpAndSettle();
    final saved = env.recipes.all.singleWhere((r) => r.isUserCreated);
    expect(saved.sourceUrl, 'https://example.com/omelette');
  });

  testWidgets('a shared post without recipe markup is read by the AI', (
    tester,
  ) async {
    final env = await TestEnv.create();
    env.web.html = _instagramPage;
    env.ai.recipeJson = _aiRecipe;
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final router = buildRouter(initialLocation: '/home');
    await tester.pumpWidget(env.wrapRouter(router));
    await tester.pumpAndSettle();
    router.push('/import-shared', extra: 'https://www.instagram.com/p/abc/');
    await tester.pumpAndSettle();

    expect(env.ai.lastText, contains('Omelette! 2 eggs'));
    expect(find.text('חביתה מהפוסט'), findsOneWidget);
  });

  testWidgets('when nothing can be read, the share is shown with a way on', (
    tester,
  ) async {
    await _share(tester, 'https://www.tiktok.com/@chef/video/1');
    expect(find.byKey(const Key('share_import_error')), findsOneWidget);
    expect(find.text('https://www.tiktok.com/@chef/video/1'), findsOneWidget);
    await tester.tap(find.byKey(const Key('share_import_manual')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('editor_save')), findsOneWidget);
  });

  testWidgets('an English recipe site is translated into Hebrew by the AI', (
    tester,
  ) async {
    final env = await TestEnv.create();
    env.web.html = _englishPage;
    env.ai.translate = (lines) => [for (final l in lines) 'עב:$l'];
    await _pumpShare(tester, env, 'https://example.com/omelette');
    // Ingredients come from the page's own lines; the AI only translates the words.
    expect(env.ai.lastText, isNull);
    expect(env.ai.lastTranslated, contains('Simple omelette'));
    expect(find.text('עב:Simple omelette'), findsOneWidget);
  });

  testWidgets('without the AI an English recipe still opens as written', (
    tester,
  ) async {
    final env = await TestEnv.create();
    env.web.html = _englishPage;
    env.ai.recipeJson = null;
    await _pumpShare(tester, env, 'https://example.com/omelette');
    expect(find.text('Simple omelette'), findsOneWidget);
  });

  testWidgets('a TikTok caption comes from the embed endpoint', (tester) async {
    final env = await TestEnv.create();
    const video = 'https://www.tiktok.com/@chef/video/1';
    env.web.pages[video] = '<html></html>';
    env.web.pages[Uri.https('www.tiktok.com', '/oembed', {
          'url': video,
        }).toString()] =
        '{"title":"Omelette: 2 eggs, salt. Beat and fry."}';
    env.ai.recipeJson = _aiRecipe;
    await _pumpShare(tester, env, video);
    expect(env.ai.lastText, contains('Omelette: 2 eggs'));
    expect(find.text('חביתה מהפוסט'), findsOneWidget);
  });

  testWidgets('a pasted caption is read when the post gave nothing', (
    tester,
  ) async {
    final env = await TestEnv.create();
    await _pumpShare(tester, env, 'https://www.instagram.com/p/abc/');
    expect(find.byKey(const Key('share_import_error')), findsOneWidget);
    env.ai.recipeJson = _aiRecipe;
    await tester.enterText(
      find.byKey(const Key('share_import_paste')),
      'Omelette! 2 eggs, salt. Beat and fry.',
    );
    await tester.tap(find.byKey(const Key('share_import_read_paste')));
    await tester.pumpAndSettle();
    expect(env.ai.lastText, contains('Beat and fry'));
    expect(find.text('חביתה מהפוסט'), findsOneWidget);
    await tester.tap(find.byKey(const Key('editor_save')));
    await tester.pumpAndSettle();
    expect(
      env.recipes.all.singleWhere((r) => r.isUserCreated).sourceUrl,
      'https://www.instagram.com/p/abc/',
    );
  });

  test('a recipe is Hebrew when its title or most lines are', () {
    expect(
      recipeJsonIsHebrew({'title': 'חביתה', 'ingredients': <String>[]}),
      isTrue,
    );
    expect(
      recipeJsonIsHebrew({
        'title': 'Omelette',
        'ingredients': ['2 eggs', 'salt'],
      }),
      isFalse,
    );
  });
}

const _englishPage = '''
<html><head><script type="application/ld+json">{"@type":"Recipe","name":"Simple omelette",
"recipeIngredient":["2 eggs","salt"],"recipeInstructions":"Beat the eggs and fry"}</script></head></html>
''';

Future<void> _pumpShare(WidgetTester tester, TestEnv env, String text) async {
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final router = buildRouter(initialLocation: '/home');
  await tester.pumpWidget(env.wrapRouter(router));
  await tester.pumpAndSettle();
  router.push('/import-shared', extra: text);
  await tester.pumpAndSettle();
}
