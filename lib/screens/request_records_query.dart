/// SQL and bound values for a page of request records.
/// Filter categories intentionally retain the existing OR semantics.
({String sql, List<Object?> parameters}) buildRequestRecordsQuery({
  required String coreStart,
  required String begin,
  required String end,
  required int limit,
  required int offset,
  required Iterable<String> networks,
  required Iterable<String> hosts,
  required Iterable<String> ports,
  required Iterable<String> processes,
  required Iterable<String> chains,
  required Iterable<String> rules,
}) {
  final conditions = <String>[];
  final values = <Object?>[coreStart, begin, end];

  void add(String condition, String value, {bool twice = false}) {
    conditions.add(condition);
    values.add(value);
    if (twice) values.add(value);
  }

  for (final value in networks) {
    add('network = ?', value);
  }
  for (final value in hosts) {
    add('(host = ? OR destination_ip = ?)', value, twice: true);
  }
  for (final value in ports) {
    add('destination_port = ?', value);
  }
  for (final value in processes) {
    add('(process = ? OR package = ?)', value, twice: true);
  }
  for (final value in chains) {
    add('chain1 = ?', value);
  }
  for (final value in rules) {
    add('rule0 = ?', value);
  }

  final filter = conditions.isEmpty ? '' : ' AND (${conditions.join(' OR ')})';
  values.addAll([limit, offset]);
  return (
    sql:
        '''
SELECT * FROM records
WHERE core_start = ?
AND ((method != '' AND method != 'track:idle') OR end IS NOT NULL)
AND persist >= ? AND persist <= ?$filter
ORDER BY persist ASC LIMIT ? OFFSET ?;''',
    parameters: values,
  );
}
