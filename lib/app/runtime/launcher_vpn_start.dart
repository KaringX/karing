import 'dart:async';

enum LauncherVpnAction { connect, disconnect, reconnect }

enum AutomaticStartResult { succeeded, skipped, failed }

/// Revoked by a newer OFF. Read-only waits may be abandoned and the caller
/// must not dispatch new work or present superseded results after revocation.
/// It does not cancel mutating calls already running, including native start.
class LauncherStartGuard {
  LauncherStartGuard._(this._isLatestStopRevision);

  final bool Function() _isLatestStopRevision;
  final Completer<void> _cancelled = Completer<void>();
  // A late presentation may outlive the queued start operation itself.
  bool get isCurrent => !_cancelled.isCompleted && _isLatestStopRevision();
  Future<void> get cancelled => _cancelled.future;

  /// Abandon the Dart wait only. Use exclusively for read-only operations;
  /// the underlying call continues and its result is ignored after revocation.
  Future<T?> awaitRead<T extends Object>(Future<T> Function() read) async {
    if (!isCurrent) return null;
    final value = await Future.any<T?>([
      Future<T>.sync(read),
      cancelled.then<T?>((_) => null),
    ]);
    return isCurrent ? value : null;
  }

  void _cancel() {
    if (!_cancelled.isCompleted) _cancelled.complete();
  }
}

/// Orders Android launcher commands, including the automatic launch start.
/// Adjacent requests of the same kind share their work, but ON/OFF/ON must
/// preserve the intervening OFF. A failed operation does not poison the queue.
/// An unfinished mutating operation retains its place: OFF must not race it.
class LauncherVpnStart {
  Future<void> _tail = Future<void>.value();
  static final Object _automatic = Object();
  Object? _lastAction;
  AutomaticStartResult? _automaticResult;
  Future<bool>? _lastResult;
  int _revision = 0;
  bool _hasExplicitAction = false;
  int _stopRevision = 0;
  LauncherStartGuard? _activeStart;

  Future<bool> _withStartGuard(
    int stopRevision,
    Future<bool> Function(LauncherStartGuard) operation,
  ) async {
    if (stopRevision != _stopRevision) return false;
    final guard = LauncherStartGuard._(() => stopRevision == _stopRevision);
    _activeStart = guard;
    try {
      final success = await operation(guard);
      return guard.isCurrent && success;
    } finally {
      _activeStart = null;
    }
  }

  Future<bool> autoConnect(
    Future<AutomaticStartResult> Function(LauncherStartGuard) operation,
  ) {
    if (_hasExplicitAction) return Future<bool>.value(false);
    final stopRevision = _stopRevision;
    return _enqueue(
      _automatic,
      () => _withStartGuard(stopRevision, (guard) async {
        _automaticResult = await operation(guard);
        return _automaticResult == AutomaticStartResult.succeeded;
      }),
    );
  }

  Future<bool> explicit(
    LauncherVpnAction action,
    Future<bool> Function(LauncherStartGuard? guard) operation, {
    required Future<void> Function(bool Function() isCurrent) onSuccess,
  }) async {
    _hasExplicitAction = true;
    final isOff = action == LauncherVpnAction.disconnect;
    if (isOff) {
      _stopRevision++;
      _activeStart?._cancel();
    }
    final stopRevision = _stopRevision;
    final revision = ++_revision;
    bool isCurrent() => revision == _revision;
    final previousAuto =
        action == LauncherVpnAction.connect &&
            identical(_lastAction, _automatic)
        ? _lastResult
        : null;
    Future<bool> explicitOperation() async {
      if (isOff) return operation(null);
      if (stopRevision != _stopRevision) return false;
      if (previousAuto != null) {
        if (await previousAuto) return stopRevision == _stopRevision;
        if (_automaticResult != AutomaticStartResult.skipped) return false;
      }
      return _withStartGuard(stopRevision, operation);
    }

    final success = await _enqueue(action, explicitOperation);
    if (success && isCurrent()) await onSuccess(isCurrent);
    return success;
  }

  Future<bool> _enqueue(Object action, Future<bool> Function() operation) {
    final previous = _lastResult;
    if (_lastAction == action && previous != null) return previous;
    final result = _tail.then((_) => operation());
    _lastAction = action;
    _lastResult = result;
    _tail = result.then<void>(
      (_) => _clear(result),
      onError: (Object error, StackTrace stack) => _clear(result),
    );
    return result;
  }

  void _clear(Future<bool> result) {
    if (identical(_lastResult, result)) {
      _lastResult = null;
      _lastAction = null;
    }
  }
}

enum LauncherVpnState { unknown, down, starting, up, stopping }

/// Reads real service state through an adapter. A completed stop call alone
/// does not prove the service has disconnected.
class LauncherVpnTransition {
  const LauncherVpnTransition({
    required this.readState,
    required this.wait,
    required this.isActive,
    this.maxWaits = 40,
    this.onConfirmedStart,
    this.startGuard,
    this.offReadTimeout = const Duration(seconds: 2),
  });

  final Future<LauncherVpnState> Function() readState;
  final Future<void> Function() wait;
  final bool Function() isActive;
  final int maxWaits;
  final void Function()? onConfirmedStart;
  final LauncherStartGuard? startGuard;
  final Duration offReadTimeout;

  /// Bounds only Dart's wait for this read. Null is not a service state and
  /// must never be treated as a confirmation or as permission to call stop.
  Future<LauncherVpnState?> readOffState() =>
      Future<LauncherVpnState>.sync(readState)
          .then<LauncherVpnState?>((state) => state)
          .timeout(offReadTimeout, onTimeout: () => null);

  Future<LauncherVpnState?> _readState() {
    final guard = startGuard;
    return guard == null ? readState() : guard.awaitRead(readState);
  }

  /// Auto-connect must not wait for another actor's stop and restart the VPN.
  /// Unlike an explicit ON request, it only starts from an already-down state.
  Future<AutomaticStartResult> connectAutomatically(
    Future<bool> Function() start,
  ) async {
    if (!isActive()) return AutomaticStartResult.skipped;
    final state = await _readState();
    if (!isActive() ||
        state != LauncherVpnState.down && state != LauncherVpnState.unknown) {
      return AutomaticStartResult.skipped;
    }
    return await _startAndConfirm(start)
        ? AutomaticStartResult.succeeded
        : AutomaticStartResult.failed;
  }

  Future<bool> connect(Future<bool> Function() start) async {
    final state = await _settled({
      LauncherVpnState.up,
      LauncherVpnState.starting,
      LauncherVpnState.down,
      LauncherVpnState.unknown,
    });
    if (state == LauncherVpnState.up) return true;
    if (state == LauncherVpnState.starting) {
      // Observe the existing attempt without silently retrying its failure.
      return await _settled({
            LauncherVpnState.up,
            LauncherVpnState.down,
            LauncherVpnState.unknown,
            LauncherVpnState.stopping,
          }) ==
          LauncherVpnState.up;
    }
    if (state == LauncherVpnState.down || state == LauncherVpnState.unknown) {
      return _startAndConfirm(start);
    }
    return false;
  }

  Future<bool> _startAndConfirm(Future<bool> Function() start) async {
    if (!isActive() || !await start()) return false;
    // A native acknowledgement is not confirmation of a connection.
    for (var i = 0; i <= maxWaits && isActive(); i++) {
      final state = await _readState();
      if (state == null || !isActive()) return false;
      if (state == LauncherVpnState.up) {
        onConfirmedStart?.call();
        return true;
      }
      if (state == LauncherVpnState.stopping) return false;
      if (i < maxWaits) await wait();
    }
    return false;
  }

  Future<bool> disconnect(Future<void> Function() stop) async {
    // A transient unknown state is not evidence of a stopped service. Wait
    // for an actionable state; if it becomes up/starting, actually stop it.
    final state = await _settled({
      LauncherVpnState.down,
      LauncherVpnState.up,
      LauncherVpnState.starting,
      LauncherVpnState.stopping,
    }, read: readOffState);
    if (!isActive() || state == null) return false;
    if (state == LauncherVpnState.down) return true;
    // Mutating calls deliberately have no Dart timeout or early release.
    if (state != LauncherVpnState.stopping) await stop();
    return await _settled({LauncherVpnState.down}, read: readOffState) ==
        LauncherVpnState.down;
  }

  Future<LauncherVpnState?> _settled(
    Set<LauncherVpnState> accepted, {
    Future<LauncherVpnState?> Function()? read,
  }) async {
    for (var i = 0; i <= maxWaits && isActive(); i++) {
      final state = await (read ?? _readState)();
      if (state == null || !isActive()) return null;
      if (accepted.contains(state)) return state;
      if (i < maxWaits) await wait();
    }
    return null;
  }
}
