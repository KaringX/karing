import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/urltest_group_custom_conflicts.dart';

PreProxyGroupTags group(String remark, String preProxy, List<String> tags) {
  return PreProxyGroupTags(remark, preProxy, tags);
}

void main() {
  test('no conflict when each tag belongs to one group only', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X']),
      group('B', 'Q', ['Y']),
    ]);
    expect(conflicts, isEmpty);
  });

  test('no conflict when shared tag has identical pre-proxy', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X', 'W']),
      group('B', 'P', ['X']),
      group('C', 'P', ['W']),
    ]);
    expect(conflicts, isEmpty);
  });

  test('issue #2466 case: shared node with different pre-proxies', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X']),
      group('B', 'Q', ['X']),
    ]);
    expect(conflicts.length, 1);
    expect(conflicts[0].tag, 'X');
    expect(conflicts[0].groups.length, 2);
    expect(conflicts[0].groups[0].remark, 'A');
    expect(conflicts[0].groups[0].preProxy, 'P');
    expect(conflicts[0].groups[1].remark, 'B');
    expect(conflicts[0].groups[1].preProxy, 'Q');
  });

  test('empty pre-proxy counts as its own setting', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X']),
      group('B', '', ['X']),
    ]);
    expect(conflicts.length, 1);
    expect(conflicts[0].groups[0].remark, 'A');
    expect(conflicts[0].groups[0].preProxy, 'P');
    expect(conflicts[0].groups[1].remark, 'B');
    expect(conflicts[0].groups[1].preProxy, '');
  });

  test('same tag twice in one group is not a conflict', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X', 'X']),
    ]);
    expect(conflicts, isEmpty);
  });

  test('three groups with mixed settings are one conflict', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X']),
      group('B', 'P', ['X']),
      group('C', 'Q', ['X']),
    ]);
    expect(conflicts.length, 1);
    expect(conflicts[0].groups.length, 3);
  });

  test('results sorted by tag, groups sorted by remark then pre-proxy', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('B', 'Q', ['Z', 'Y']),
      group('A', 'Q', ['Z', 'Y']),
      group('C', '', ['Z']),
      group('D', 'P', ['Y']),
    ]);
    expect(conflicts.map((c) => c.tag).toList(), ['Y', 'Z']);
    expect(
        conflicts[0].groups.map((g) => '${g.remark}(${g.preProxy})').toList(),
        ['A(Q)', 'B(Q)', 'D(P)']);
    expect(
        conflicts[1].groups.map((g) => '${g.remark}(${g.preProxy})').toList(),
        ['A(Q)', 'B(Q)', 'C()']);
  });

  test('formatting renders empty pre-proxy as dash', () {
    final conflicts = findPreProxySharedNodeConflicts([
      group('A', 'P', ['X']),
      group('B', '', ['X']),
    ]);
    expect(formatPreProxySharedNodeConflicts(conflicts),
        ['"X": A(P), B(-)']);
  });
}
