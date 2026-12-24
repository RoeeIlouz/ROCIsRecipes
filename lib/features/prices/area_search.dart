import 'package:rocis_recipes/features/prices/price_snapshot.dart';

final RegExp _latin = RegExp('[A-Za-z]');

/// Hebrew letters as rough Latin consonants. Letters that are usually vowels or silent in
/// transliteration (alef, he, het, ayin, vav, yod) map to nothing, so "Dizengoff" meets "דיזנגוף".
const Map<String, String> _hebrew = {
  'ב': 'v', 'ג': 'g', 'ד': 'd', 'ז': 'z', 'ט': 't', 'כ': 'k', 'ך': 'k',
  'ל': 'l', 'מ': 'm', 'ם': 'm', 'נ': 'n', 'ן': 'n', 'ס': 's', 'פ': 'p',
  'ף': 'p', 'צ': 'z', 'ץ': 'z', 'ק': 'k', 'ר': 'r', 'ש': 's', 'ת': 't',
};

/// Latin spellings reduced to the same consonants as [_hebrew]; longest first.
const List<(String, String)> _latinPairs = [
  ('tz', 'z'), ('ts', 'z'), ('sh', 's'), ('ch', ''), ('kh', ''), ('th', 't'),
  ('ph', 'p'), ('ck', 'k'),
  ('b', 'v'), ('w', 'v'), ('v', 'v'), ('f', 'p'), ('p', 'p'), ('c', 'k'),
  ('q', 'k'), ('k', 'k'), ('x', 'k'), ('g', 'g'), ('d', 'd'), ('z', 'z'),
  ('t', 't'), ('l', 'l'), ('m', 'm'), ('n', 'n'), ('s', 's'), ('r', 'r'),
];

String _collapse(StringBuffer b) {
  final out = StringBuffer();
  String? last;
  for (final ch in b.toString().split('')) {
    if (ch != last) out.write(ch);
    last = ch;
  }
  return out.toString();
}

/// Consonant outline of Hebrew text, e.g. "דיזנגוף 50, תל אביב" -> "dzngptlv".
String hebrewSkeleton(String text) {
  final b = StringBuffer();
  final chars = text.split('');
  for (var i = 0; i < chars.length; i++) {
    // A double vav is a consonant "v" ("תקווה" -> "tkv").
    if (chars[i] == 'ו' && i + 1 < chars.length && chars[i + 1] == 'ו') {
      b.write('v');
      i++;
      continue;
    }
    b.write(_hebrew[chars[i]] ?? '');
  }
  return _collapse(b);
}

/// Consonant outline of a Latin transliteration, e.g. "Dizengoff" -> "dzngp".
String latinSkeleton(String text) {
  final s = text.toLowerCase();
  final b = StringBuffer();
  var i = 0;
  outer:
  while (i < s.length) {
    for (final (from, to) in _latinPairs) {
      if (s.startsWith(from, i)) {
        b.write(to);
        i += from.length;
        continue outer;
      }
    }
    i++; // vowels, h, j, y, digits, spaces and punctuation
  }
  return _collapse(b);
}

/// Whether [store] matches what the user typed: the branch name or address contains it, or, for a
/// query in Latin letters ("Dizengoff", "Tel Aviv"), its consonants match a transliteration of the
/// Hebrew name or address. The price data has no English city or street names, so this is a
/// best-effort phonetic match.
bool storeMatchesArea(PriceStore store, String query) {
  final q = query.trim();
  if (q.isEmpty) return false;
  final lower = q.toLowerCase();
  if (store.name.toLowerCase().contains(lower) ||
      store.address.toLowerCase().contains(lower)) {
    return true;
  }
  if (!_latin.hasMatch(q)) return false;
  final key = latinSkeleton(q);
  // Too few consonants would match almost every branch.
  if (key.length < 3) return false;
  return hebrewSkeleton(store.address).contains(key) ||
      hebrewSkeleton(store.name).contains(key);
}
