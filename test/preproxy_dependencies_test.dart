import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/preproxy_dependencies.dart';

class Group {
  const Group(this.name, this.preProxy);
  final String name;
  final String preProxy;
}

Set<String> excluded(String current, Iterable<Group> groups) =>
    preProxyExcludedNames(
      current,
      groups,
      nameOf: (group) => group.name,
      preProxyOf: (group) => group.preProxy,
    );

Iterable<List<T>> permutations<T>(List<T> items) sync* {
  if (items.isEmpty) {
    yield <T>[];
    return;
  }
  for (var i = 0; i < items.length; i++) {
    final remaining = [...items]..removeAt(i);
    for (final rest in permutations(remaining)) {
      yield [items[i], ...rest];
    }
  }
}

void main() {
  test('candidate excludes A for the exact original failing sorted chain', () {
    const groups = [
      Group('A', 'B'),
      Group('B', 'C'),
      Group('C', 'Z'),
      Group('Z', ''),
    ];
    expect(excluded('Z', groups), {'Z', 'C', 'B', 'A'});
  });

  test('all permutations of reverse-ordered chain and unrelated group', () {
    const groups = [
      Group('A', 'B'),
      Group('B', 'C'),
      Group('C', 'Z'),
      Group('Z', ''),
      Group('U', ''),
    ];
    var count = 0;
    for (final order in permutations(groups)) {
      expect(excluded('Z', order), {'Z', 'C', 'B', 'A'});
      count++;
    }
    expect(count, 120);
  });

  test('deep branching, unrelated nodes, and empty dependency sentinel', () {
    const groups = [
      Group('root', ''),
      Group('one', 'root'),
      Group('two', 'root'),
      Group('three', 'one'),
      Group('four', 'three'),
      Group('five', 'two'),
      Group('other', ''),
      Group('otherChild', 'other'),
      Group('dangling', 'missing'),
    ];
    expect(excluded('root', groups), {
      'root',
      'one',
      'two',
      'three',
      'four',
      'five',
    });
    expect(excluded('not-in-list', groups), {'not-in-list'});
    expect(excluded('root', <Group>[]), {'root'});
  });

  test(
    'connected cycles and self-loops terminate; unrelated cycles remain',
    () {
      const groups = [
        Group('root', 'b'),
        Group('a', 'root'),
        Group('b', 'a'),
        Group('outside', 'outside'),
        Group('u', 'v'),
        Group('v', 'u'),
        Group('child', 'outside'),
      ];
      expect(excluded('root', groups), {'root', 'a', 'b'});
      expect(excluded('outside', groups), {'outside', 'child'});
      expect(excluded('u', groups), {'u', 'v'});
    },
  );

  test('duplicate-name edges are retained in either input order', () {
    const groups = [
      Group('X', 'root'),
      Group('X', 'other'),
      Group('child', 'X'),
      Group('other', ''),
    ];
    for (final order in permutations(groups)) {
      expect(excluded('root', order), {'root', 'X', 'child'});
      expect(excluded('other', order), {'other', 'X', 'child'});
    }
  });

  test('iterative traversal handles a long chain', () {
    final groups = [
      for (var i = 0; i < 20000; i++)
        Group('n$i', i == 0 ? 'root' : 'n${i - 1}'),
    ];
    final result = excluded('root', groups);
    expect(result.length, 20001);
    expect(result, contains('n19999'));
  });

  test('random graphs match independent chain-following oracle', () {
    final random = Random(9100);
    for (var run = 0; run < 1000; run++) {
      final groups = <Group>[];
      final count = random.nextInt(30);
      for (var i = 0; i < count; i++) {
        final edge = random.nextInt(count + 1);
        groups.add(Group('n$i', edge == count ? '' : 'n$edge'));
      }
      final current = random.nextBool() && count > 0
          ? 'n${random.nextInt(count)}'
          : 'external';
      final byName = {for (final group in groups) group.name: group.preProxy};
      final expected = <String>{current};
      for (final group in groups) {
        final visited = <String>{};
        var next = group.name;
        while (next.isNotEmpty && visited.add(next)) {
          if (next == current) {
            expected.add(group.name);
            break;
          }
          next = byName[next] ?? '';
        }
      }
      expect(excluded(current, groups), expected);
    }
  });
}
