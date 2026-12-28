import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/subscription_error_hint.dart';

void main() {
  final t = Translations();

  void expectAll(Iterable<String> errors, String expected) {
    for (final error in errors) {
      expect(subscriptionErrorHint(error, t), expected, reason: error);
    }
  }

  test('recognizes only anchored HTTP and download status signatures', () {
    expectAll([
      'download profile failed: 401',
      'download profile failed:403',
      'HTTP status 401',
      'http statusCode:403',
      ' HTTP STATUS: 401 ',
    ], t.meta.subscriptionHintAccess);
    expectAll([
      'HTTP status 404',
      'http status: 410',
      'download profile failed: 404',
    ], t.meta.subscriptionHintNotFound);
    expectAll([
      'HTTP status 429',
      'download profile failed: 429',
    ], t.meta.subscriptionHintRateLimited);
    expectAll([
      'HTTP status 500',
      'HTTP status 503',
      'HTTP status 522',
      'download profile failed: 599',
    ], t.meta.subscriptionHintServer);
  });

  test(
    'unsupported, malformed, embedded, and conflicting statuses are unknown',
    () {
      expectAll([
        '',
        '401',
        'HTTP status 408',
        'HTTP status 400',
        'HTTP status 499',
        'HTTP status 511',
        'download profile failed: 511',
        'HTTP status 600',
        'HTTP status 0500',
        'HTTP status 4012',
        'HTTP status 401x',
        'HTTP status 401/404',
        'HTTP status 401; HTTP status 404',
        'download profile failed: 401 HTTP status 503',
        'download profile failed: 401: 403',
        'HTTP status 404\nHTTP status 500',
        'prefix HTTP status 401',
        'https://example.test/401?status=404&token=SECRET',
        'https://example.test/HTTP%20status%20404',
        'opaque_HTTP status 401_SECRET',
        'token=abc401def',
        'download profile failed: https://example.test/401',
        'HTTP status 401 https://example.test/secret',
        'FormatException: HTTP status 403',
        'DNS error for https://example.test/401',
        'cloudflare',
        'x' * 2049,
      ], t.meta.subscriptionHintUnknown);
    },
  );

  test('recognizes exact known network errors', () {
    expectAll([
      'Failed host lookup',
      'SocketException: Failed host lookup',
      'Name or service not known',
      'Temporary failure in name resolution',
      'Connection refused',
      'SocketException: Connection refused',
      'Connection reset by peer',
      'Network is unreachable',
      'HandshakeException',
      'HandshakeException: Handshake error in client',
      'TLS handshake failed',
      'TimeoutException',
      'Connection timed out',
      'Request timed out',
    ], t.meta.subscriptionHintNetwork);
  });

  test('recognizes structured DNS failures without matching URLs or secrets', () {
    expectAll([
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: No address associated with hostname, errno = 7)",
      "download profile failed: SocketException: Failed host lookup: 'host.invalid' (OS Error: Name or service not known, errno = -2)",
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: nodename nor servname provided, or not known, errno = 8)",
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: No such host is known., errno = 11001)",
      "SocketException: Failed host lookup: 'host.invalid'",
    ], t.meta.subscriptionHintNetwork);
    expectAll([
      "https://example.test/SocketException: Failed host lookup: 'host.invalid'",
      "SocketException: Failed host lookup: 'https://user:SECRET@example.test/path' (OS Error: Name or service not known, errno = -2)",
      "SocketException: Failed host lookup: 'host.invalid/path' (OS Error: Name or service not known, errno = -2)",
      "SocketException: Failed host lookup: 'host.invalid?token=SECRET' (OS Error: Name or service not known, errno = -2)",
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: SECRET, errno = 1)",
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: Name or service not known, errno = -2) SECRET",
      "download profile failed:  SocketException: Failed host lookup: 'host.invalid'",
      "Download profile failed: SocketException: Failed host lookup: 'host.invalid'",
      "prefix SocketException: Failed host lookup: 'host.invalid'",
      "SocketException: Failed host lookup: 'host.invalid' HTTP status 503",
      "SocketException: Failed host lookup: 'host.invalid'\nHTTP status 500",
      'https://example.test/no%20servers%20found',
      'https://example.test/HTTP%20status%20503',
      'https://example.test/connection%20refused',
      'https://example.test/download%20profile%20failed:%20511',
      "download profile failed: https://example.test/SocketException: Failed host lookup: 'host.invalid'",
      "SocketException: Failed host lookup: 'host.invalid' (OS Error: Name or service not known, errno = -2) https://example.test/token=SECRET",
    ], t.meta.subscriptionHintUnknown);
  });

  test(
    'localized no-server value is recognized only as an exact string',
    () async {
      for (final locale in AppLocale.values) {
        final local = await locale.build();
        final value = local.meta.profileAddNoServerAvaliable;
        expect(
          subscriptionErrorHint(value, local),
          local.meta.subscriptionHintContent,
        );
        for (final decorated in [
          ' $value',
          '$value ',
          'prefix $value',
          '$value SECRET',
          'https://example.test/$value',
        ]) {
          expect(
            subscriptionErrorHint(decorated, local),
            local.meta.subscriptionHintUnknown,
            reason: locale.toString(),
          );
        }
      }
    },
  );

  test('recognizes anchored content errors, not incidental mentions', () {
    expectAll([
      'FormatException',
      'FormatException: Unexpected character',
      'No servers',
      'No servers found',
      'No servers available',
    ], t.meta.subscriptionHintContent);
    expectAll([
      'https://example.test/FormatException',
      'prefix FormatException: Unexpected character',
      'not a FormatException',
      'No servers found at https://example.test/secret',
      'a no servers found b',
      'FormatException: HTTP status 401',
      'FormatException:\nHTTP status 500',
    ], t.meta.subscriptionHintUnknown);
  });

  test('every result is a locale constant and never includes secrets', () {
    const secrets = [
      'SECRET_BEARER_401_404',
      'https://user:SECRET_PASSWORD@example.test/429?token=SECRET_TOKEN',
      'FormatException: SECRET_FORMAT_TOKEN',
      'HTTP status 500 SECRET_HEADER',
      'SocketException: Failed host lookup: SECRET_HOST',
    ];
    final allowed = {
      t.meta.subscriptionHintUnknown,
      t.meta.subscriptionHintAccess,
      t.meta.subscriptionHintNotFound,
      t.meta.subscriptionHintRateLimited,
      t.meta.subscriptionHintServer,
      t.meta.subscriptionHintNetwork,
      t.meta.subscriptionHintContent,
    };
    for (final input in secrets) {
      final hint = subscriptionErrorHint(input, t);
      expect(allowed, contains(hint));
      expect(hint, isNot(contains('SECRET')));
      expect(hint, isNot(contains(input)));
    }
  });
}
