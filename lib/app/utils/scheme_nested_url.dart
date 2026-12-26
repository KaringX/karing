/// Returns the already-decoded outer query parameter without decoding the
/// nested URL's own percent escapes a second time.
String? schemeNestedUrl(Uri uri) => uri.queryParameters["url"];
