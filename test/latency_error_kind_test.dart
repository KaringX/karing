import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/latency_error_hint.dart';
import 'package:karing/screens/latency_error_kind.dart';

void main() {
  final en = LocaleSettings.instance.getTranslations(AppLocale.en);
  final de = LocaleSettings.instance.getTranslations(AppLocale.de);
  test('exact diagnostics and structured transport wrappers', () {
    final cases = <String, LatencyErrorKind>{
      'connect: connection refused': LatencyErrorKind.refused,
      'dial tcp 192.0.2.1:443: connect: connection refused':
          LatencyErrorKind.refused,
      'read: connection reset by peer': LatencyErrorKind.reset,
      'unexpected EOF': LatencyErrorKind.closed,
      'network is unreachable': LatencyErrorKind.unreachable,
      'context deadline exceeded': LatencyErrorKind.timeout,
      'failed host lookup: example.com': LatencyErrorKind.dnsLookup,
      'lookup timeout.example on 192.0.2.53:53: no such host':
          LatencyErrorKind.dnsLookup,
      'dns server timeout': LatencyErrorKind.dnsNoResponse,
      'dns server returned SERVFAIL': LatencyErrorKind.dnsServer,
      'http: too many redirects': LatencyErrorKind.redirects,
      'x509: certificate has expired or is not yet valid: current time 2025-01-01T00:00:00Z is after 2024-01-01T00:00:00Z':
          LatencyErrorKind.certExpired,
      'x509: certificate is valid for a.example.com, not b.example.com':
          LatencyErrorKind.certName,
      'x509: certificate signed by unknown authority':
          LatencyErrorKind.certUntrusted,
      'tls: handshake failure': LatencyErrorKind.tls,
      'invalid http response': LatencyErrorKind.invalidHttp,
      'unexpected HTTP status code: 503': LatencyErrorKind.httpStatus,
      'test cancelled': LatencyErrorKind.cancelled,
      'Get "https://self-signed.example/timeout": connection refused':
          LatencyErrorKind.refused,
    };
    for (final entry in cases.entries) {
      expect(classifyLatencyError(entry.key), entry.value, reason: entry.key);
    }
  });

  test('ambiguous, conflicting, or unstructured inputs remain generic', () {
    final inputs = [
      'connection refused: context deadline exceeded',
      'context deadline exceeded: connection refused',
      'connect: connection refused: connection reset',
      'x509: certificate has expired or is not yet valid: connection refused',
      'certificate is valid for a.example, not b.example: connection refused',
      'failed host lookup: connection refused',
      'Get "https://example.test": connection refused: context deadline exceeded',
      'https://example.test/path: connection refused',
      'https://connection-refused.example/timeout',
      'secret: connection refused',
      'secret=connection refused',
      'connection refused.example',
      'timeout.example',
      'configuration does not match',
      'dns settings error',
      'quota exceeded',
      'operation canceled',
      'connection refused\ncontext deadline exceeded',
    ];
    for (final input in inputs) {
      expect(
        classifyLatencyError(input),
        LatencyErrorKind.unknown,
        reason: input,
      );
      expect(
        latencyErrorWithHint(input, en),
        en.meta.latencyErrorHintUnknown,
        reason: input,
      );
    }
  });

  test(
    'full long messages are classified without truncation or input leakage',
    () {
      final longToken = List.filled(12000, 'z').join();
      final raw = 'Get "https://example.test/$longToken": connection refused';
      expect(classifyLatencyError(raw), LatencyErrorKind.refused);
      expect(
        latencyErrorWithHint(raw, en),
        en.meta.latencyErrorHintConnectionRefused,
      );
      expect(latencyErrorWithHint(raw, en), isNot(contains(longToken)));
      final conflicting = '$raw: context deadline exceeded';
      expect(classifyLatencyError(conflicting), LatencyErrorKind.unknown);
      expect(
        latencyErrorWithHint(conflicting, en),
        en.meta.latencyErrorHintUnknown,
      );
      expect(
        classifyLatencyError('$longToken: connection refused'),
        LatencyErrorKind.unknown,
      );
    },
  );

  test('localized timeout only matches the whole message', () {
    expect(
      latencyErrorWithHint(de.meta.connectTimeout, de),
      de.meta.latencyErrorHintTimeout,
    );
    expect(
      latencyErrorWithHint('secret ${de.meta.connectTimeout}', de),
      de.meta.latencyErrorHintUnknown,
    );
    expect(
      classifyLatencyError('', localizedTimeout: ''),
      LatencyErrorKind.unknown,
    );
    expect(
      classifyLatencyError(
        'connection refused',
        localizedTimeout: 'connection refused',
      ),
      LatencyErrorKind.unknown,
    );
  });
}
