/// Returns [current] and all group names that transitively depend on it.
///
/// Each group is an edge from its name to its non-empty pre-proxy name.
/// Duplicate names retain all of their edges. The traversal uses names as
/// vertices, matching the picker and its name-based references. Expected time
/// and space are O(V + E), including when the input contains cycles.
Set<String> preProxyExcludedNames<T>(
  String current,
  Iterable<T> groups, {
  required String Function(T) nameOf,
  required String Function(T) preProxyOf,
}) {
  final dependents = <String, List<String>>{};
  for (final group in groups) {
    final preProxy = preProxyOf(group);
    if (preProxy.isEmpty) continue; // Empty means no pre-proxy.
    dependents.putIfAbsent(preProxy, () => <String>[]).add(nameOf(group));
  }

  final visited = <String>{current};
  final pending = <String>[current];
  while (pending.isNotEmpty) {
    final name = pending.removeLast();
    for (final dependent in dependents[name] ?? const <String>[]) {
      if (visited.add(dependent)) pending.add(dependent);
    }
  }
  return visited;
}
