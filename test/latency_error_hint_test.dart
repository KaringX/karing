import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/latency_error_hint.dart';

void main() {
  final Translations t = LocaleSettings.instance.getTranslations(AppLocale.en);

  group('latencyErrorWithHint returns only a localized hint', () {
    test('never includes the original error or a secret', () {
      final raw = 'secret-token-8cb0b3: connection refused';
      final text = latencyErrorWithHint(raw, t);
      expect(text, t.meta.latencyErrorHintUnknown);
      expect(text, isNot(contains('secret-token-8cb0b3')));
    });
  });

  group('latencyErrorWithHint maps known patterns', () {
    late String text;

    Future<void> hintFor(String raw, List<String> expectParts) async {
      text = latencyErrorWithHint(raw, t);
      for (final p in expectParts) {
        expect(
          text.contains(p),
          isTrue,
          reason: "'$p' missing from hint for '$raw': $text",
        );
      }
    }

    testWidgets("connection refused", (tester) async {
      await hintFor("connect: connection refused", ["refused"]);
    });
    testWidgets("connection reset", (tester) async {
      await hintFor("read: connection reset by peer", ["interrupted"]);
    });
    testWidgets("closed/EOF", (tester) async {
      await hintFor("unexpected EOF", ["closed before the test finished"]);
    });
    testWidgets("network unreachable", (tester) async {
      await hintFor("network is unreachable", ["could not reach"]);
    });
    testWidgets("timeout", (tester) async {
      await hintFor("request timeout", ["took too long"]);
    });
    testWidgets("deadline exceeded counts as timeout", (tester) async {
      await hintFor("context deadline exceeded", ["took too long"]);
    });
    testWidgets("dns lookup failed", (tester) async {
      await hintFor("failed host lookup: example.com", ["resolve"]);
    });
    testWidgets("dns server no response", (tester) async {
      await hintFor("dns server timeout", ["did not respond"]);
    });
    testWidgets("cert expired", (tester) async {
      await hintFor("x509: certificate has expired", ["valid period"]);
    });
    testWidgets("cert name mismatch", (tester) async {
      await hintFor("x509: certificate is valid for a.com, not b.com", [
        "does not match",
      ]);
    });
    testWidgets("cert untrusted", (tester) async {
      await hintFor("certificate signed by unknown authority", ["verified"]);
    });
    testWidgets("tls handshake", (tester) async {
      await hintFor("tls: handshake failure", ["secure connection"]);
    });
    testWidgets("too many redirects", (tester) async {
      await hintFor("http: too many redirects", ["redirected too many times"]);
    });
    testWidgets("unknown stays generic", (tester) async {
      await hintFor("some completely unknown failure", [
        "Check your connection",
      ]);
    });
  });

  group("hedging rules", () {
    testWidgets("a refused connection is not diagnosed as offline node", (
      tester,
    ) async {
      final text = latencyErrorWithHint("connect: connection refused", t);
      expect(text.toLowerCase().contains("offline"), isFalse);
    });
    testWidgets("a timeout does not claim a specific stage", (tester) async {
      final text = latencyErrorWithHint("request timeout", t);
      expect(text.toLowerCase().contains("dns"), isFalse);
      expect(text.toLowerCase().contains("certificate"), isFalse);
    });
  });
}
