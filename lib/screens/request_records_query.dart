/// SQL and bound values for a page of request records.
/// Values within each category are alternatives; categories narrow the result.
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

  void addCategory(
    Iterable<String> items,
    String condition, {
    bool twice = false,
  }) {
    final alternatives = <String>[];
    for (final value in items) {
      alternatives.add(condition);
      values.add(value);
      if (twice) values.add(value);
    }
    if (alternatives.isNotEmpty) {
      conditions.add('(${alternatives.join(' OR ')})');
    }
  }

  addCategory(networks, 'network = ?');
  addCategory(hosts, '(host = ? OR destination_ip = ?)', twice: true);
  addCategory(ports, 'destination_port = ?');
  addCategory(processes, '(process = ? OR package = ?)', twice: true);
  addCategory(chains, 'chain1 = ?');
  addCategory(rules, 'rule0 = ?');

  final filter = conditions.isEmpty ? '' : ' AND ${conditions.join(' AND ')}';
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
