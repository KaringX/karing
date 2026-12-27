import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/widgets/emoji_presentation.dart' as emoji;

void main() {
  test('recognized sequences are classified without changing UTF-16', () {
    final samples = <String>['😀', '😀️', '🇺🇸', '👩‍💻', '👍🏽', '1️⃣', '❤️'];
    for (final sample in samples) {
      final parts = emoji.classify(sample);
      expect(parts, hasLength(1), reason: sample);
      expect(
        parts.single.presentation,
        emoji.Presentation.emoji,
        reason: sample,
      );
      expect(parts.single.start, 0, reason: sample);
      expect(parts.single.end, sample.length, reason: sample);
      expect(parts.single.text.codeUnits, sample.codeUnits, reason: sample);
      expect(emoji.mightContainEmoji(sample), isTrue, reason: sample);
    }
  });

  test('text presentation and unrecognized clusters stay text', () {
    for (final sample in <String>[
      'A',
      'Ω',
      '1',
      '#',
      '©',
      '❤',
      '❤︎',
      '😀︎',
      '😀́',
    ]) {
      final parts = emoji.classify(sample);
      expect(parts, hasLength(1), reason: sample);
      expect(
        parts.single.presentation,
        emoji.Presentation.text,
        reason: sample,
      );
      expect(parts.single.text.codeUnits, sample.codeUnits, reason: sample);
    }
  });

  test(
    'mixed bidirectional text and isolated surrogates round-trip exactly',
    () {
      final input =
          'ABC العربية 🇺🇸 日本 😀' +
          String.fromCharCodes([0xd800, 0x61, 0xdc00]);
      final parts = emoji.classify(input);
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
    },
  );

  test('fast path keeps ordinary ASCII out of Unicode classification', () {
    expect(emoji.mightContainEmoji('ASCII 123 !? # *'), isFalse);
    expect(emoji.mightContainEmoji('1️⃣'), isTrue);
    expect(emoji.mightContainEmoji('a' * 200000), isFalse);
  });
}
