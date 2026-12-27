import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/widgets/emoji_presentation.dart' as emoji;
import 'package:karing/screens/widgets/emoji_unicode_data.dart' as data;

Iterable<String> _vectors(String name) sync* {
  for (final line in File('data/$name').readAsLinesSync()) {
    final body = line.split('#').first.trim();
    if (body.isNotEmpty) yield body;
  }
}

String _sequence(String codepoints) => String.fromCharCodes(
  codepoints.trim().split(RegExp(r'\s+')).map((s) => int.parse(s, radix: 16)),
);

void _roundTrips(String input, List<emoji.ClassifiedGrapheme> parts) {
  var offset = 0;
  for (final part in parts) {
    expect(part.start, offset);
    expect(
      part.text.codeUnits,
      input.substring(part.start, part.end).codeUnits,
    );
    offset = part.end;
  }
  expect(offset, input.length);
  expect(parts.map((part) => part.text).join().codeUnits, input.codeUnits);
}

void main() {
  test('Unicode 18 grapheme-break vectors', () {
    var count = 0;
    for (final line in _vectors('GraphemeBreakTest-18.txt')) {
      final fields = line.split(RegExp(r'\s+'));
      final codepoints = <int>[];
      final expected = <int>[0];
      var units = 0;
      for (var i = 1; i < fields.length; i += 2) {
        final cp = int.parse(fields[i], radix: 16);
        codepoints.add(cp);
        units += cp > 0xffff ? 2 : 1;
        if (fields[i + 1] == '÷') expected.add(units);
      }
      final input = String.fromCharCodes(codepoints);
      final parts = emoji.classify(input);
      expect([0, ...parts.map((part) => part.end)], expected, reason: line);
      _roundTrips(input, parts);
      count++;
    }
    expect(count, 853);
  });

  test('Unicode 18 emoji-test sequences and fast-path coverage', () {
    final counts = <String, int>{};
    for (final line in _vectors('emoji-test-18.txt')) {
      final fields = line.split(';');
      final codepoints = fields.first.trim().split(RegExp(r'\s+'));
      final status = fields[1].trim();
      final input = _sequence(fields.first);
      final parts = emoji.classify(input);
      final isTextDefault = status == 'unqualified' && codepoints.length == 1;
      expect(parts, hasLength(1), reason: line);
      expect(
        parts.single.presentation,
        isTextDefault ? emoji.Presentation.text : emoji.Presentation.emoji,
        reason: line,
      );
      if (!isTextDefault)
        expect(emoji.mightContainEmoji(input), isTrue, reason: line);
      _roundTrips(input, parts);
      counts[status] = (counts[status] ?? 0) + 1;
    }
    expect(counts, {
      'fully-qualified': 3963,
      'unqualified': 243,
      'minimally-qualified': 1029,
      'component': 9,
    });
  });

  test('standardized VS15 and VS16 sequences', () {
    var text = 0, color = 0;
    for (final line in _vectors('emoji-variation-sequences-18.txt')) {
      final fields = line.split(';');
      final input = _sequence(fields.first);
      final isText = fields[1].trim() == 'text style';
      final parts = emoji.classify(input);
      expect(parts, hasLength(1), reason: line);
      expect(
        parts.single.presentation,
        isText ? emoji.Presentation.text : emoji.Presentation.emoji,
        reason: line,
      );
      _roundTrips(input, parts);
      if (isText) {
        text++;
      } else {
        color++;
      }
    }
    expect(text, 371);
    expect(color, 371);
  });

  test('default emoji bases with explicit VS15 and VS16', () {
    var count = 0;
    for (var i = 0; i < data.emojiPresentationRanges.length; i += 3) {
      for (
        var cp = data.emojiPresentationRanges[i];
        cp <= data.emojiPresentationRanges[i + 1];
        cp++
      ) {
        for (final selector in [0xfe0e, 0xfe0f]) {
          final input = String.fromCharCodes([cp, selector]);
          final parts = emoji.classify(input);
          expect(parts, hasLength(1), reason: lineDescription(cp, selector));
          expect(
            parts.single.presentation,
            selector == 0xfe0e
                ? emoji.Presentation.text
                : emoji.Presentation.emoji,
            reason: lineDescription(cp, selector),
          );
          _roundTrips(input, parts);
        }
        count++;
      }
    }
    expect(count, 1228);
  });
}

String lineDescription(int cp, int selector) =>
    'U+${cp.toRadixString(16)} U+${selector.toRadixString(16)}';
