enum ServerSortMode { original, latency, nameAscending, nameDescending }

ServerSortMode serverSortMode({required bool latency, required int nameOrder}) {
  switch (nameOrder) {
    case 1:
      return ServerSortMode.nameAscending;
    case 2:
      return ServerSortMode.nameDescending;
    default:
      return latency ? ServerSortMode.latency : ServerSortMode.original;
  }
}

int serverNameOrder(ServerSortMode mode) {
  switch (mode) {
    case ServerSortMode.nameAscending:
      return 1;
    case ServerSortMode.nameDescending:
      return 2;
    case ServerSortMode.original:
    case ServerSortMode.latency:
      return 0;
  }
}

/// Returns a stable, case-insensitive name ordering without changing [servers].
List<T> sortServersByName<T>(
  List<T> servers,
  String Function(T) nameOf, {
  required bool descending,
}) {
  final indexed = [
    for (var i = 0; i < servers.length; i++)
      (index: i, server: servers[i], name: nameOf(servers[i]).toLowerCase()),
  ];
  indexed.sort((a, b) {
    final byName = a.name.compareTo(b.name);
    if (byName != 0) {
      return descending ? -byName : byName;
    }
    return a.index.compareTo(b.index);
  });
  return [for (final entry in indexed) entry.server];
}
