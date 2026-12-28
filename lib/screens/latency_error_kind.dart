/// Best-effort classification of unstructured errors. Unknown is preferred to
/// guessing. Inputs are never returned by this classifier.
enum LatencyErrorKind {
  redirects,
  certExpired,
  certName,
  certUntrusted,
  tls,
  dnsLookup,
  dnsNoResponse,
  dnsServer,
  invalidHttp,
  httpStatus,
  refused,
  reset,
  closed,
  unreachable,
  timeout,
  cancelled,
  unknown,
}

/// Recognizes whole diagnostic messages, not substrings. Only known transport
/// wrappers are stripped; arbitrary prose, secrets and URL text are not
/// treated as diagnostic context. This also rejects chained/conflicting errors
/// rather than selecting whichever signature happened to occur first.
LatencyErrorKind classifyLatencyError(String raw, {String? localizedTimeout}) {
  var error = raw.trim();
  if (error.isEmpty || error.contains('\n') || error.contains('\r')) {
    return LatencyErrorKind.unknown;
  }

  // Quoted Go net/http URL wrapper. Do not inspect the URL as an error. A URL
  // without this explicit wrapper is not evidence of a diagnostic.
  final urlWrapper = RegExp(
    r'^Get "https?://[^"\s]+": (.+)$',
    caseSensitive: false,
  );
  final urlMatch = urlWrapper.firstMatch(error);
  if (urlMatch != null) error = urlMatch.group(1)!;

  // Known Go/Dart transport wrappers, rather than arbitrary colon prefixes.
  final dialWrapper = RegExp(
    r'^dial (?:tcp|tcp4|tcp6|udp|udp4|udp6) (?:\[[0-9a-f:.]+\]|[a-z0-9._-]+):[0-9]{1,5}: (.+)$',
    caseSensitive: false,
  );
  final operationWrapper = RegExp(
    r'^(?:connect|read|write): (.+)$',
    caseSensitive: false,
  );
  // Bounded wrapper nesting avoids accepting arbitrary repeated contexts.
  for (var i = 0; i < 4; i++) {
    final match =
        dialWrapper.firstMatch(error) ?? operationWrapper.firstMatch(error);
    if (match == null) break;
    error = match.group(1)!;
  }

  final kinds = <LatencyErrorKind>{};
  void exact(LatencyErrorKind kind, List<String> signatures) {
    if (signatures.contains(error.toLowerCase())) kinds.add(kind);
  }

  bool whole(String pattern) =>
      RegExp('^(?:$pattern)\$', caseSensitive: false).hasMatch(error);

  exact(LatencyErrorKind.redirects, [
    'too many redirects',
    'http: too many redirects',
  ]);
  exact(LatencyErrorKind.certExpired, [
    'certificate has expired',
    'certificate is not yet valid',
    'x509: certificate has expired',
    'x509: certificate is not yet valid',
    'x509: certificate has expired or is not yet valid',
  ]);
  // Go's x509 message may contain timestamps after the diagnostic. Limit the
  // suffix to the timestamp format, not unconstrained untrusted text.
  if (whole(
    r'x509: certificate has expired or is not yet valid: current time [0-9t:.+z-]+ is (?:after|before) [0-9t:.+z-]+',
  )) {
    kinds.add(LatencyErrorKind.certExpired);
  }
  // Restrict names to DNS-like tokens; no arbitrary trailing message.
  if (whole(
        r'(?:x509: )?certificate is valid for [a-z0-9*_.-]+(?:, [a-z0-9*_.-]+)*, not [a-z0-9*_.-]+',
      ) ||
      whole(r'certificate hostname mismatch')) {
    kinds.add(LatencyErrorKind.certName);
  }
  exact(LatencyErrorKind.certUntrusted, [
    'certificate signed by unknown authority',
    'x509: certificate signed by unknown authority',
    'self-signed certificate',
    'certificate verify failed',
  ]);
  exact(LatencyErrorKind.tls, [
    'tls: handshake failure',
    'tls handshake failed',
  ]);
  exact(LatencyErrorKind.dnsLookup, ['dns lookup failed']);
  if (whole(r'failed host lookup: [a-z0-9_.-]+') ||
      whole(r"failed host lookup: '[a-z0-9_.-]+'") ||
      whole(
        r'lookup [a-z0-9_.-]+ on (?:\[[0-9a-f:.]+\]|[a-z0-9_.-]+):[0-9]{1,5}: no such host',
      )) {
    kinds.add(LatencyErrorKind.dnsLookup);
  }
  exact(LatencyErrorKind.dnsNoResponse, [
    'dns server did not respond',
    'dns server timeout',
  ]);
  if (whole(r'dns server returned (?:servfail|refused|nxdomain)')) {
    kinds.add(LatencyErrorKind.dnsServer);
  }
  exact(LatencyErrorKind.invalidHttp, [
    'invalid http response',
    'malformed http response',
  ]);
  if (whole(r'unexpected http status(?: code)?: [45][0-9]{2}')) {
    kinds.add(LatencyErrorKind.httpStatus);
  }
  exact(LatencyErrorKind.refused, ['connection refused']);
  exact(LatencyErrorKind.reset, [
    'connection reset by peer',
    'connection reset',
  ]);
  exact(LatencyErrorKind.closed, [
    'connection closed',
    'connection closed before response',
    'unexpected eof',
    'eof',
  ]);
  exact(LatencyErrorKind.unreachable, [
    'network is unreachable',
    'network unreachable',
    'no route to host',
  ]);
  exact(LatencyErrorKind.timeout, [
    'context deadline exceeded',
    'i/o timeout',
    'request timeout',
    'connection timed out',
  ]);
  exact(LatencyErrorKind.cancelled, [
    'context canceled',
    'context cancelled',
    'request canceled',
    'request cancelled',
    'test cancelled',
  ]);
  // Localized timeout is only accepted as the entire original message, never
  // as a substring, wrapper payload, or blank localization.
  if (localizedTimeout != null &&
      localizedTimeout.trim().isNotEmpty &&
      raw.trim().toLowerCase() == localizedTimeout.trim().toLowerCase()) {
    kinds.add(LatencyErrorKind.timeout);
  }
  return kinds.length == 1 ? kinds.single : LatencyErrorKind.unknown;
}
