import 'dart:convert';

import 'package:rocis_recipes/features/recipes/recipe_web.dart';
import 'package:rocis_recipes/features/share/caption_recipe.dart';

final _linkPattern = RegExp(r'''https?://[^\s<>"']+''', caseSensitive: false);

/// The first web address in text shared from another app ("Look at this https://instagram.com/p/x/ ...").
/// Trailing punctuation that is part of the sentence, not the address, is dropped.
Uri? firstLinkIn(String text) {
  final m = _linkPattern.firstMatch(text);
  if (m == null) return null;
  final raw = m.group(0)!.replaceAll(RegExp(r'[.,;:!?)\]]+$'), '');
  return parseRecipeLink(raw);
}

/// The shared text without its web address, or empty when the address was all that was shared.
String textWithoutLinks(String text) =>
    text.replaceAll(_linkPattern, ' ').replaceAll(RegExp(r'\s+'), ' ').trim();

final _metaPattern = RegExp(r'<meta\b[^>]*>', caseSensitive: false);
final _attrPattern = RegExp(
  r'''(\w[\w:-]*)\s*=\s*(?:"([^"]*)"|'([^']*)')''',
  caseSensitive: false,
);

/// What a page says about itself in its preview tags: the title and the description. For an
/// Instagram or TikTok post the description usually carries the caption, which is where creators
/// write the recipe. Null when the page has neither.
String? pagePreviewText(String html) {
  final tags = <String, String>{};
  for (final meta in _metaPattern.allMatches(html)) {
    final attrs = <String, String>{};
    for (final a in _attrPattern.allMatches(meta.group(0)!)) {
      attrs[a.group(1)!.toLowerCase()] = a.group(2) ?? a.group(3) ?? '';
    }
    final key = (attrs['property'] ?? attrs['name'])?.toLowerCase();
    final content = attrs['content'];
    if (key == null || content == null || content.trim().isEmpty) continue;
    tags.putIfAbsent(key, () => _decode(content));
  }
  String? clean(String? s) {
    final c = s == null ? '' : cleanCaption(s);
    return c.isEmpty ? null : c;
  }

  final title = clean(tags['og:title'] ?? tags['twitter:title']);
  final description = clean(
    tags['og:description'] ??
        tags['twitter:description'] ??
        tags['description'],
  );
  // Instagram repeats the whole caption in the title and in the description: keep it once.
  if (description == null) return title;
  if (title == null || description.contains(title)) return description;
  if (title.contains(description)) return title;
  return '$title\n$description';
}

/// The text the on-device AI should read for a share: what was shared plus the page preview, each
/// only once.
String aiTextForShare(String shared, String? preview) {
  final own = textWithoutLinks(shared);
  final parts = [
    if (own.isNotEmpty) own,
    if (preview != null && preview.trim().isNotEmpty && !own.contains(preview))
      preview.trim(),
  ];
  return parts.join('\n\n');
}

String _decode(String s) {
  var out = s
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&apos;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&nbsp;', ' ');
  out = out.replaceAllMapped(RegExp(r'&#x([0-9a-f]+);', caseSensitive: false), (
    m,
  ) {
    final code = int.tryParse(m.group(1)!, radix: 16);
    return code == null ? '' : String.fromCharCode(code);
  });
  out = out.replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
    final code = int.tryParse(m.group(1)!);
    return code == null ? '' : String.fromCharCode(code);
  });
  return out.trim();
}

/// TikTok's public embed endpoint for a video link; it answers with the caption in `title`. Null for
/// links that are not TikTok.
Uri? oembedUriFor(Uri link) {
  final host = link.host.toLowerCase();
  if (host != 'tiktok.com' && !host.endsWith('.tiktok.com')) return null;
  return Uri.https('www.tiktok.com', '/oembed', {'url': link.toString()});
}

/// The caption in an oEmbed answer, or null when there is none.
String? captionFromOembed(String body) {
  try {
    final data = jsonDecode(body);
    final title = data is Map ? data['title'] : null;
    return title is String && title.trim().isNotEmpty ? title.trim() : null;
  } catch (_) {
    return null;
  }
}

final _hebrew = RegExp(r'[֐-׿]');

/// Whether a recipe read from a page is already in Hebrew (its title or most ingredient lines).
bool recipeJsonIsHebrew(Map<String, dynamic> json) {
  final lines = [
    json['title'],
    ...(json['ingredients'] as List? ?? const []),
  ].whereType<String>().toList();
  if (lines.isEmpty) return false;
  final hebrew = lines.where(_hebrew.hasMatch).length;
  return hebrew * 2 >= lines.length;
}

/// A page's recipe written out as plain text, for the AI to translate into Hebrew.
String recipeJsonAsText(Map<String, dynamic> json) {
  final b = StringBuffer('${json['title'] ?? ''}\n');
  if (json['servings'] != null) b.writeln('Servings: ${json['servings']}');
  if (json['minutes'] != null)
    b.writeln('Total time: ${json['minutes']} minutes');
  b.writeln('Ingredients:');
  for (final i in (json['ingredients'] as List? ?? const [])) {
    b.writeln('- $i');
  }
  b.writeln('Steps:');
  var n = 1;
  for (final s in (json['steps'] as List? ?? const [])) {
    b.writeln('${n++}. $s');
  }
  return b.toString().trim();
}
