/// Tracks the reload markers reserved by one Update All operation.
///
/// The owner entry must also be invalidated when a profile is removed, so an older
/// operation cannot release a marker acquired by a newer operation.
class ReloadAllReservations {
  ReloadAllReservations(this._reloading, this._owners);

  final Set<String> _reloading;
  final Map<String, Object> _owners;
  final Map<String, Object> _reserved = {};

  /// Releases a single or automatic update unless a newer batch owns the ID.
  static void releaseNonBatch(
    String groupId,
    Set<String> reloading,
    Map<String, Object> owners,
  ) {
    if (!owners.containsKey(groupId)) {
      reloading.remove(groupId);
    }
  }

  Iterable<String> get groupIds => _reserved.keys;

  void reserve(String groupId) {
    if (_reloading.add(groupId)) {
      final owner = Object();
      _owners[groupId] = owner;
      _reserved[groupId] = owner;
    }
  }

  bool owns(String groupId) {
    final owner = _reserved[groupId];
    return owner != null && identical(_owners[groupId], owner);
  }

  void release(String groupId) {
    if (owns(groupId)) {
      _owners.remove(groupId);
      _reloading.remove(groupId);
    }
  }

  void releaseAll() {
    for (final groupId in _reserved.keys) {
      release(groupId);
    }
  }
}
