import 'package:karing/i18n/strings.g.dart';

// Deliberately recognize whole, unambiguous error signatures only. Never
// interpolate an exception, URL, response body, or any other input into a hint.
final _status = RegExp(
  r'^(?:download profile failed:[ \t]*|http[ \t]+status(?:code)?(?:[ \t]*:[ \t]*|[ \t]+))([0-9]{3})$',
  caseSensitive: false,
);
final _formatException = RegExp(r'^FormatException(?:: [^\r\n]{1,512})?$');
// Match the structured Dart DNS exception, not arbitrary text mentioning it.
// The host must be a DNS name, never a URL, path, credential, or query string.
// OS descriptions are deliberately limited to common DNS failures.
final _failedHostLookup = RegExp(
  r"^(?:download profile failed: )?SocketException: Failed host lookup: '"
  r"([a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)*\.?)'"
  r'(?: \(OS Error: (?:No address associated with hostname|Name or service not known|Temporary failure in name resolution|nodename nor servname provided, or not known|No such host is known\.), errno = -?[0-9]{1,10}\))?$',
  caseSensitive: false,
);
// A format error that also presents a status is ambiguous, even if the status
// is in the exception message. Do not guess which error actually happened.
final _embeddedStatus = RegExp(
  r'(?:download[ \t]+profile[ \t]+failed[ \t]*:|http[ \t]+status(?:code)?(?:[ \t]*:|[ \t]+))[ \t]*[0-9]{3}',
  caseSensitive: false,
);

const _networkErrors = <String>{
  'failed host lookup',
  'socketexception: failed host lookup',
  'name or service not known',
  'temporary failure in name resolution',
  'connection refused',
  'socketexception: connection refused',
  'connection reset by peer',
  'socketexception: connection reset by peer',
  'network is unreachable',
  'socketexception: network is unreachable',
  'handshakeexception',
  'handshakeexception: handshake error in client',
  'tls handshake failed',
  'timeoutexception',
  'connection timed out',
  'socketexception: connection timed out',
  'request timed out',
};

const _contentErrors = <String>{
  'no servers',
  'no servers found',
  'no servers available',
};

/// Returns only a static, localized hint; the raw error is never returned.
/// Unknown, decorated, malformed, or conflicting errors remain generic.
String subscriptionErrorHint(String raw, Translations t) {
  // Avoid doing potentially expensive matching on an unbounded response body.
  if (raw.length > 2048) return t.meta.subscriptionHintUnknown;
  // This is an app-generated localized error, not a pattern to search for.
  if (raw == t.meta.profileAddNoServerAvaliable) {
    return t.meta.subscriptionHintContent;
  }
  final error = raw.trim();
  final match = _status.firstMatch(error);
  if (match != null) {
    final code = int.parse(match.group(1)!);
    if (code == 401 || code == 403) return t.meta.subscriptionHintAccess;
    if (code == 404 || code == 410) return t.meta.subscriptionHintNotFound;
    if (code == 429) return t.meta.subscriptionHintRateLimited;
    // 511 is network authentication required, not an origin-server outage.
    if (code >= 500 && code <= 599 && code != 511) {
      return t.meta.subscriptionHintServer;
    }
    return t.meta.subscriptionHintUnknown;
  }

  if (_embeddedStatus.hasMatch(error)) return t.meta.subscriptionHintUnknown;
  final lower = error.toLowerCase();
  if (_networkErrors.contains(lower)) return t.meta.subscriptionHintNetwork;
  final dnsMatch = _failedHostLookup.firstMatch(error);
  if (dnsMatch != null &&
      dnsMatch.end == error.length &&
      dnsMatch.group(1)!.length <= 253 &&
      // Keep the wrapper exact even though DNS/OS matching ignores case.
      (!lower.startsWith('download profile failed: ') ||
          error.startsWith('download profile failed: '))) {
    return t.meta.subscriptionHintNetwork;
  }
  if (_contentErrors.contains(lower) || _formatException.hasMatch(error)) {
    return t.meta.subscriptionHintContent;
  }
  return t.meta.subscriptionHintUnknown;
}
