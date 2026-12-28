import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/latency_error_kind.dart';

/// Return only a fixed localized hint; raw errors are handled separately.
String latencyErrorWithHint(String latency, Translations tcontext) {
  final meta = tcontext.meta;
  final kind = classifyLatencyError(
    latency,
    localizedTimeout: meta.connectTimeout,
  );
  final hint = switch (kind) {
    LatencyErrorKind.redirects => meta.latencyErrorHintTooManyRedirects,
    LatencyErrorKind.certExpired => meta.latencyErrorHintCertExpired,
    LatencyErrorKind.certName => meta.latencyErrorHintCertNameMismatch,
    LatencyErrorKind.certUntrusted => meta.latencyErrorHintCertUntrusted,
    LatencyErrorKind.tls => meta.latencyErrorHintTlsHandshake,
    LatencyErrorKind.dnsLookup => meta.latencyErrorHintDnsLookupFailed,
    LatencyErrorKind.dnsNoResponse => meta.latencyErrorHintDnsNoResponse,
    LatencyErrorKind.dnsServer => meta.latencyErrorHintDnsServerError,
    LatencyErrorKind.invalidHttp => meta.latencyErrorHintInvalidHttpResponse,
    LatencyErrorKind.httpStatus => meta.latencyErrorHintHttpStatus,
    LatencyErrorKind.refused => meta.latencyErrorHintConnectionRefused,
    LatencyErrorKind.reset => meta.latencyErrorHintConnectionReset,
    LatencyErrorKind.closed => meta.latencyErrorHintConnectionClosed,
    LatencyErrorKind.unreachable => meta.latencyErrorHintNetworkUnreachable,
    LatencyErrorKind.timeout => meta.latencyErrorHintTimeout,
    LatencyErrorKind.cancelled => meta.latencyErrorHintCancelled,
    LatencyErrorKind.unknown => meta.latencyErrorHintUnknown,
  };
  return hint;
}
