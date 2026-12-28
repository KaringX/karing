import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/request_records_query.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Database db;
  setUp(() {
    db = sqlite3.openInMemory();
    db.execute('''CREATE TABLE records (
      core_start TEXT, method TEXT, end TEXT, persist TEXT, network TEXT,
      host TEXT, destination_ip TEXT, destination_port INTEGER,
      process TEXT, package TEXT, chain1 TEXT, rule0 TEXT
    )''');
    db.execute(
      '''INSERT INTO records VALUES
      ('start', 'connect', NULL, '2026-01-01', 'tcp', 'example',
       '192.0.2.1', 443, ?, ?, 'chain', 'rule'),
      ('start', 'connect', NULL, '2026-01-02', 'udp', 'other',
       '192.0.2.2', 53, 'other', 'safe', 'other', 'other')''',
      ["O'Brien", "org.o'brien"],
    );
  });
  tearDown(() => db.close());

  ({String sql, List<Object?> parameters}) query({
    Iterable<String> networks = const [],
    Iterable<String> hosts = const [],
    Iterable<String> ports = const [],
    Iterable<String> processes = const [],
    Iterable<String> chains = const [],
    Iterable<String> rules = const [],
    int limit = 10,
    int offset = 0,
  }) => buildRequestRecordsQuery(
    coreStart: 'start',
    begin: '2025',
    end: '2027',
    limit: limit,
    offset: offset,
    networks: networks,
    hosts: hosts,
    ports: ports,
    processes: processes,
    chains: chains,
    rules: rules,
  );

  test('apostrophes in both process and package match exact values', () {
    for (final value in ["O'Brien", "org.o'brien"]) {
      final q = query(processes: [value]);
      expect(q.sql, isNot(contains(value)));
      expect(db.select(q.sql, q.parameters).length, 1);
      expect(db.select(q.sql, q.parameters).first['process'], "O'Brien");
    }
  });

  test('process names with punctuation match exactly', () {
    final value = "O'Brien (Helper); beta";
    db.execute("UPDATE records SET process = ? WHERE process = 'other'", [
      value,
    ]);
    final q = query(processes: [value]);
    final rows = db.select(q.sql, q.parameters);
    expect(rows.length, 1);
    expect(rows.first['process'], value);
  });

  test('existing OR behavior remains across filter categories', () {
    final q = query(processes: ["O'Brien"], networks: ['udp']);
    expect(db.select(q.sql, q.parameters).length, 2);
  });

  test('both host fields and integer port filters work', () {
    expect(
      db
          .select(
            query(hosts: ['192.0.2.1']).sql,
            query(hosts: ['192.0.2.1']).parameters,
          )
          .length,
      1,
    );
    final q = query(ports: ['443']);
    expect(db.select(q.sql, q.parameters).length, 1);
  });

  test('empty filters and pagination retain existing behavior', () {
    final q = query(limit: 1, offset: 1);
    final rows = db.select(q.sql, q.parameters);
    expect(rows.length, 1);
    expect(rows.first['process'], 'other');
  });
}
