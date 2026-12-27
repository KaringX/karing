/// Unicode 18.0 extended-grapheme classifier. It never rewrites input UTF-16.
import 'emoji_unicode_data.dart';

enum Presentation { text, emoji }

class ClassifiedGrapheme {
  /// Code-unit offsets into the original Dart String, [start, end).
  final int start, end;
  final String text;
  final Presentation presentation;
  const ClassifiedGrapheme(this.start, this.end, this.text, this.presentation);
  @override
  String toString() => '$presentation [$start,$end) $text';
}

// Tables contain sorted disjoint inclusive ranges with one value per range.
int _lookup(List<int> ranges, int cp) {
  var lo = 0, hi = ranges.length ~/ 3 - 1;
  while (lo <= hi) {
    final mid = (lo + hi) >> 1, i = mid * 3;
    if (cp < ranges[i]) {
      hi = mid - 1;
    } else if (cp > ranges[i + 1]) {
      lo = mid + 1;
    } else {
      return ranges[i + 2];
    }
  }
  return 0;
}

class _Scalar {
  final int cp, start, end, gcb, incb;
  final bool ep;
  _Scalar(this.cp, this.start, this.end)
    : gcb = _lookup(graphemeRanges, cp),
      incb = _lookup(indicRanges, cp),
      ep = _lookup(pictographicRanges, cp) != 0;
}

List<_Scalar> _scalars(String s) {
  final result = <_Scalar>[];
  for (var i = 0; i < s.length;) {
    final start = i, a = s.codeUnitAt(i++);
    var cp = a;
    if (a >= 0xd800 && a <= 0xdbff && i < s.length) {
      final b = s.codeUnitAt(i);
      if (b >= 0xdc00 && b <= 0xdfff) {
        i++;
        cp = 0x10000 + ((a - 0xd800) << 10) + b - 0xdc00;
      }
    }
    result.add(_Scalar(cp, start, i));
  }
  return result;
}

// UAX #29 rev. for Unicode 18.0, GB3 through GB13. Other = 0.
bool _breakAt(List<_Scalar> s, int i, int precedingRiCount) {
  final a = s[i - 1].gcb, b = s[i].gcb;
  const cr = 1,
      lf = 2,
      control = 3,
      extend = 4,
      zwj = 5,
      ri = 6,
      prepend = 7,
      spacing = 8,
      l = 9,
      v = 10,
      t = 11,
      lv = 12,
      lvt = 13;
  if (a == cr && b == lf) return false; // GB3
  if (a == cr || a == lf || a == control) return true; // GB4
  if (b == cr || b == lf || b == control) return true; // GB5
  if (a == l && (b == l || b == v || b == lv || b == lvt)) return false;
  if ((a == lv || a == v) && (b == v || b == t)) return false;
  if ((a == lvt || a == t) && b == t) return false;
  if (b == extend || b == zwj) return false;
  if (b == spacing) return false;
  if (a == prepend) return false;
  // Unicode 18 GB9c: InCB=Linker InCB=Extend* × InCB=Consonant.
  if (s[i].incb == 1) {
    var j = i - 1;
    while (j >= 0 && s[j].incb == 2) {
      j--;
    }
    if (j >= 0 && s[j].incb == 3) return false;
  }
  // GB11: Extended_Pictographic Extend* ZWJ × Extended_Pictographic.
  if (s[i].ep && a == zwj) {
    var j = i - 2;
    while (j >= 0 && s[j].gcb == extend) {
      j--;
    }
    if (j >= 0 && s[j].ep) return false;
  }
  if (a == ri && b == ri && precedingRiCount.isOdd) return false;
  return true;
}

/// Conservatively detects strings that may contain an emoji presentation.
/// ASCII keycap bases need a non-ASCII selector or combining keycap mark.
bool mightContainEmoji(String value) {
  for (var i = 0; i < value.length; i++) {
    final unit = value.codeUnitAt(i);
    if (unit == 0x00a9 ||
        unit == 0x00ae ||
        (unit >= 0x2000 && unit <= 0x32ff) ||
        (unit >= 0xd800 && unit <= 0xdbff) ||
        unit == 0xfe0e ||
        unit == 0xfe0f) {
      return true;
    }
  }
  return false;
}

/// Segment into Unicode 18 extended grapheme clusters. Even unpaired UTF-16
/// surrogates are retained verbatim. Classification is exact-match to Unicode
/// 18 emoji-test entries except unqualified singletons (default text style),
/// and default-emoji base characters with an additional VS16.
List<ClassifiedGrapheme> classify(String input) {
  final scalars = _scalars(input), result = <ClassifiedGrapheme>[];
  if (scalars.isEmpty) return result;
  var first = 0;
  void emit(int last) {
    final start = scalars[first].start, end = scalars[last - 1].end;
    final raw = input.substring(start, end);
    final redundantVs16 =
        last - first == 2 &&
        scalars[first + 1].cp == 0xfe0f &&
        _lookup(emojiPresentationRanges, scalars[first].cp) != 0;
    final presentation = emojiSequences.contains(raw) || redundantVs16
        ? Presentation.emoji
        : Presentation.text;
    result.add(ClassifiedGrapheme(start, end, raw, presentation));
    first = last;
  }

  var precedingRiCount = scalars.first.gcb == 6 ? 1 : 0;
  for (var i = 1; i < scalars.length; i++) {
    if (_breakAt(scalars, i, precedingRiCount)) emit(i);
    precedingRiCount = scalars[i].gcb == 6 ? precedingRiCount + 1 : 0;
  }
  emit(scalars.length);
  return result;
}
