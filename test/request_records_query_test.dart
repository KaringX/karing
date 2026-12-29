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

  test('different filter categories must all match', () {
    final matching = query(processes: ["O'Brien"], networks: ['tcp']);
    expect(db.select(matching.sql, matching.parameters).length, 1);
    final nonmatching = query(processes: ["O'Brien"], networks: ['udp']);
    expect(db.select(nonmatching.sql, nonmatching.parameters), isEmpty);
  });

  test('TCP and port 443 exclude TCP:80 and UDP:443', () {
    db.execute('''INSERT INTO records VALUES
      ('start', 'connect', NULL, '2026-02-01', 'tcp', 'a',
       '192.0.2.3', 80, 'tcp80', 'p', 'chain', 'rule'),
      ('start', 'connect', NULL, '2026-02-02', 'udp', 'b',
       '192.0.2.4', 443, 'udp443', 'p', 'chain', 'rule')''');
    final q = query(networks: ['tcp'], ports: ['443']);
    final rows = db.select(q.sql, q.parameters);
    expect(rows.map((row) => row['process']), ["O'Brien"]);
  });

  test('multiple alternatives remain OR within each nonempty category', () {
    final q = query(
      networks: ['tcp', 'udp'],
      hosts: ['example', '192.0.2.2'],
      ports: ['443', '53'],
      processes: ["org.o'brien", 'safe'],
      chains: ['chain', 'other'],
      rules: ['rule', 'other'],
    );
    expect(db.select(q.sql, q.parameters).map((r) => r['network']), [
      'tcp',
      'udp',
    ]);
  });

  test('parameter ordering follows placeholders across all categories', () {
    final q = query(
      networks: ['tcp', 'udp'],
      hosts: ['example', '192.0.2.2'],
      ports: ['443'],
      processes: ["O'Brien"],
      chains: ['chain'],
      rules: ['rule'],
      limit: 3,
      offset: 1,
    );
    expect(q.parameters, [
      'start',
      '2025',
      '2027',
      'tcp',
      'udp',
      'example',
      'example',
      '192.0.2.2',
      '192.0.2.2',
      '443',
      "O'Brien",
      "O'Brien",
      'chain',
      'rule',
      3,
      1,
    ]);
    expect(q.sql, isNot(contains("O'Brien")));
  });

  test('host/IP and process/package alternatives retain their grouping', () {
    final byHostAndPackage = query(
      hosts: ['example'],
      processes: ["org.o'brien"],
    );
    expect(
      db.select(byHostAndPackage.sql, byHostAndPackage.parameters).length,
      1,
    );
    final byIpAndProcess = query(hosts: ['192.0.2.1'], processes: ["O'Brien"]);
    expect(db.select(byIpAndProcess.sql, byIpAndProcess.parameters).length, 1);
    final mismatched = query(hosts: ['example'], processes: ['safe']);
    expect(db.select(mismatched.sql, mismatched.parameters), isEmpty);
  });

  test('NULL fields match only through the other field in their category', () {
    db.execute('''INSERT INTO records VALUES
      ('start', 'connect', NULL, '2026-03-01', 'tcp', NULL,
       '192.0.2.9', 443, NULL, 'app.id', NULL, NULL)''');
    final matches = query(hosts: ['192.0.2.9'], processes: ['app.id']);
    expect(db.select(matches.sql, matches.parameters).length, 1);
    final missingChain = query(hosts: ['192.0.2.9'], chains: ['chain']);
    expect(db.select(missingChain.sql, missingChain.parameters), isEmpty);
  });

  test(
    'session, date, and method conditions still apply to grouped filters',
    () {
      db.execute(
        '''INSERT INTO records VALUES
      ('other-start', 'connect', NULL, '2026-04-01', 'tcp', 'x', 'x', 443, 'wrong-session', 'p', 'c', 'r'),
      ('start', 'connect', NULL, '2028-01-01', 'tcp', 'x', 'x', 443, 'wrong-date', 'p', 'c', 'r'),
      ('start', 'track:idle', NULL, '2026-04-02', 'tcp', 'x', 'x', 443, 'idle', 'p', 'c', 'r'),
      ('start', 'track:idle', 'done', '2026-04-03', 'tcp', 'x', 'x', 443, 'finished', 'p', 'c', 'r')''',
      );
      final q = query(networks: ['tcp'], ports: ['443']);
      expect(db.select(q.sql, q.parameters).map((r) => r['process']), [
        "O'Brien",
        'finished',
      ]);
    },
  );

  test('date bounds remain inclusive with grouped filters', () {
    db.execute(
      '''INSERT INTO records VALUES
      ('start', 'connect', NULL, '2024', 'tcp', 'x', 'x', 443, 'before', 'p', 'c', 'r'),
      ('start', 'connect', NULL, '2025', 'tcp', 'x', 'x', 443, 'begin', 'p', 'c', 'r'),
      ('start', 'connect', NULL, '2027', 'tcp', 'x', 'x', 443, 'end', 'p', 'c', 'r'),
      ('start', 'connect', NULL, '2028', 'tcp', 'x', 'x', 443, 'after', 'p', 'c', 'r')''',
    );
    final q = query(networks: ['tcp'], ports: ['443']);
    expect(db.select(q.sql, q.parameters).map((r) => r['process']), [
      'begin',
      "O'Brien",
      'end',
    ]);
  });

  test('pagination is applied after the category intersection', () {
    db.execute(
      '''INSERT INTO records VALUES
      ('start', 'connect', NULL, '2026-01-03', 'tcp', 'a', 'a', 443, 'second-match', 'p', 'c', 'r'),
      ('start', 'connect', NULL, '2026-01-04', 'udp', 'a', 'a', 443, 'not-a-match', 'p', 'c', 'r')''',
    );
    final q = query(networks: ['tcp'], ports: ['443'], limit: 1, offset: 1);
    final rows = db.select(q.sql, q.parameters);
    expect(rows.length, 1);
    expect(rows.single['process'], 'second-match');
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
