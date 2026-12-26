import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/helpers/server_sort.dart';

class _Server {
  _Server(this.name, this.id);
  final String name;
  final int id;
}

void main() {
  test('sorts by name without changing the source list', () {
    final servers = [
      _Server('Zulu', 0),
      _Server('alpha', 1),
      _Server('Bravo', 2),
    ];
    final sorted = sortServersByName(servers, (s) => s.name, descending: false);
    expect(sorted.map((s) => s.name), ['alpha', 'Bravo', 'Zulu']);
    expect(servers.map((s) => s.name), ['Zulu', 'alpha', 'Bravo']);
  });

  test('keeps original order for equal names in both directions', () {
    final servers = [_Server('b', 0), _Server('A', 1), _Server('a', 2)];
    final asc = sortServersByName(servers, (s) => s.name, descending: false);
    final desc = sortServersByName(servers, (s) => s.name, descending: true);
    expect(asc.map((s) => s.id), [1, 2, 0]);
    expect(desc.map((s) => s.id), [0, 1, 2]);
  });

  test('handles an empty list and Unicode names', () {
    expect(sortServersByName(<String>[], (s) => s, descending: false), isEmpty);
    expect(
      sortServersByName(
        ['Жук', 'яблоко', 'альфа'],
        (s) => s,
        descending: false,
      ),
      ['альфа', 'Жук', 'яблоко'],
    );
  });

  test('preserves legacy default and latency modes', () {
    expect(
      serverSortMode(latency: false, nameOrder: 0),
      ServerSortMode.original,
    );
    expect(serverSortMode(latency: true, nameOrder: 0), ServerSortMode.latency);
    expect(
      serverSortMode(latency: true, nameOrder: -1),
      ServerSortMode.latency,
    );
  });

  test('round trips the two name modes', () {
    for (final mode in [
      ServerSortMode.nameAscending,
      ServerSortMode.nameDescending,
    ]) {
      expect(
        serverSortMode(latency: false, nameOrder: serverNameOrder(mode)),
        mode,
      );
    }
    expect(serverNameOrder(ServerSortMode.original), 0);
    expect(serverNameOrder(ServerSortMode.latency), 0);
  });
}
