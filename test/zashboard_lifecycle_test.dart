import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/modules/zashboard.dart';

class FailingCloseServer extends Fake implements HttpServer {
  FailingCloseServer(this.delegate);
  final HttpServer delegate;
  bool failClose = true;

  @override
  int get port => delegate.port;

  @override
  StreamSubscription<HttpRequest> listen(
    void Function(HttpRequest)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => delegate.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  Future<dynamic> close({bool force = false}) {
    if (failClose) return Future.error(StateError('test close failure'));
    return delegate.close(force: force);
  }
}

class DeferredCloseServer extends Fake implements HttpServer {
  DeferredCloseServer(this.delegate, this.gate);
  final HttpServer delegate;
  final Future<void> gate;
  final closeStarted = Completer<void>();
  int closeCalls = 0;

  @override
  int get port => delegate.port;

  @override
  StreamSubscription<HttpRequest> listen(
    void Function(HttpRequest)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => delegate.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  Future<dynamic> close({bool force = false}) async {
    closeCalls++;
    if (!closeStarted.isCompleted) closeStarted.complete();
    if (closeCalls > 1) throw StateError('duplicate close');
    await gate;
    return delegate.close(force: force);
  }
}

class FailOnceCloseServer extends Fake implements HttpServer {
  FailOnceCloseServer(this.delegate, this.gate);
  final HttpServer delegate;
  final Future<void> gate;
  int closeCalls = 0;

  @override
  int get port => delegate.port;

  @override
  StreamSubscription<HttpRequest> listen(
    void Function(HttpRequest)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => delegate.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  Future<dynamic> close({bool force = false}) async {
    closeCalls++;
    if (closeCalls == 1) {
      await gate;
      throw StateError('first close failed');
    }
    return delegate.close(force: force);
  }
}

class ObservedCloseServer extends Fake implements HttpServer {
  ObservedCloseServer(this.delegate);
  final HttpServer delegate;
  final closed = Completer<void>();

  @override
  int get port => delegate.port;

  @override
  StreamSubscription<HttpRequest> listen(
    void Function(HttpRequest)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => delegate.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  Future<dynamic> close({bool force = false}) async {
    await delegate.close(force: force);
    if (!closed.isCompleted) closed.complete();
  }
}

Future<List<int>> reserveDistinctPorts() async {
  final first = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final second = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final ports = [first.port, second.port];
  await first.close();
  await second.close();
  return ports;
}

Future<bool> canBind(int port) async {
  try {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, port);
    await server.close();
    return true;
  } on SocketException {
    return false;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late int originalPort;
  late Future<String> Function() originalGetSecret;
  late Future<HttpServer> Function(String, int) originalBindServer;

  setUp(() async {
    await Zashboard.stop();
    originalPort = SettingManager.getConfig().htmlBoardPort;
    originalGetSecret = Zashboard.getSecret;
    originalBindServer = Zashboard.bindServer;
    Zashboard.getSecret = () async => 'test-secret';
  });

  tearDown(() async {
    await Zashboard.stop();
    SettingManager.getConfig().htmlBoardPort = originalPort;
    Zashboard.getSecret = originalGetSecret;
    Zashboard.bindServer = originalBindServer;
  });

  test('rebinds when the port changes and returns the bound port', () async {
    final ports = await reserveDistinctPorts();
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    final first = await Zashboard.start();
    expect(first.error, isNull);
    expect(Uri.parse(first.data!).port, ports[0]);
    expect(await canBind(ports[0]), isFalse);

    settings.htmlBoardPort = ports[1];
    final second = await Zashboard.start();
    expect(second.error, isNull);
    expect(Uri.parse(second.data!).port, ports[1]);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);

    final socket = await Socket.connect(InternetAddress.loopbackIPv4, ports[1]);
    socket.write(
      'POST / HTTP/1.1\r\nHost: localhost\r\n'
      'Content-Length: 0\r\nConnection: close\r\n\r\n',
    );
    final response = await utf8.decoder.bind(socket.cast<List<int>>()).join();
    expect(response, startsWith('HTTP/1.1 405'));
    socket.destroy();
  });

  test('keeps one listener when concurrent starts use the same port', () async {
    final ports = await reserveDistinctPorts();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    final results = await Future.wait(
      List.generate(8, (_) => Zashboard.start()),
    );
    expect(results.every((result) => result.error == null), isTrue);
    expect(results.map((result) => Uri.parse(result.data!).port).toSet(), {
      ports[0],
    });
    expect(await canBind(ports[0]), isFalse);
    await Future.wait([Zashboard.stop(), Zashboard.stop()]);
    expect(await canBind(ports[0]), isTrue);
  });

  test(
    'reports an occupied new port and can retry after it is released',
    () async {
      final ports = await reserveDistinctPorts();
      final occupied = await ServerSocket.bind(
        InternetAddress.loopbackIPv4,
        ports[1],
      );
      try {
        final settings = SettingManager.getConfig();
        settings.htmlBoardPort = ports[0];
        expect((await Zashboard.start()).error, isNull);
        settings.htmlBoardPort = ports[1];
        final failed = await Zashboard.start();
        expect(failed.error, isNotNull);
        expect(failed.data, isNull);
        expect(await canBind(ports[0]), isFalse);
      } finally {
        await occupied.close();
      }
      final retry = await Zashboard.start();
      expect(retry.error, isNull);
      expect(Uri.parse(retry.data!).port, ports[1]);
    },
  );

  test('stop cancels an in-flight start and leaves no listener', () async {
    final ports = await reserveDistinctPorts();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    final start = Zashboard.start();
    final stop = Zashboard.stop();
    await Future.wait([start, stop]);
    expect(await canBind(ports[0]), isTrue);
  });

  test('slow secret lookup does not block stop', () async {
    final ports = await reserveDistinctPorts();
    final requested = Completer<void>();
    final secret = Completer<String>();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    Zashboard.getSecret = () {
      requested.complete();
      return secret.future;
    };
    final start = Zashboard.start();
    try {
      await requested.future.timeout(const Duration(seconds: 3));
      await Zashboard.stop().timeout(const Duration(seconds: 3));
      expect(await canBind(ports[0]), isTrue);
    } finally {
      secret.complete('test-secret');
      expect((await start).handled, isTrue);
    }
  });

  test(
    'URL uses the bound port if settings change during secret lookup',
    () async {
      final ports = await reserveDistinctPorts();
      final settings = SettingManager.getConfig();
      final requested = Completer<void>();
      final secret = Completer<String>();
      settings.htmlBoardPort = ports[0];
      Zashboard.getSecret = () {
        requested.complete();
        return secret.future;
      };
      final start = Zashboard.start();
      await requested.future.timeout(const Duration(seconds: 3));
      settings.htmlBoardPort = ports[1];
      secret.complete('test-secret');
      expect(Uri.parse((await start).data!).port, ports[0]);
      Zashboard.getSecret = () async => 'test-secret';
      final next = await Zashboard.start();
      expect(Uri.parse(next.data!).port, ports[1]);
      expect(await canBind(ports[0]), isTrue);
      expect(await canBind(ports[1]), isFalse);
    },
  );

  test('stop and a later start do not wait for a delayed bind', () async {
    final ports = await reserveDistinctPorts();
    final started = Completer<void>();
    final gate = Completer<void>();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    Zashboard.bindServer = (address, port) async {
      if (port == ports[0]) {
        started.complete();
        await gate.future;
      }
      return HttpServer.bind(address, port);
    };
    final start = Zashboard.start();
    try {
      await started.future.timeout(const Duration(seconds: 3));
      await Zashboard.stop().timeout(const Duration(seconds: 3));
      SettingManager.getConfig().htmlBoardPort = ports[1];
      final later = await Zashboard.start().timeout(const Duration(seconds: 3));
      expect(Uri.parse(later.data!).port, ports[1]);
    } finally {
      gate.complete();
    }
    expect((await start).handled, isTrue);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);
  });

  test('rebind cancels a stale URL waiting for a secret', () async {
    final ports = await reserveDistinctPorts();
    final settings = SettingManager.getConfig();
    final requested = Completer<void>();
    final gate = Completer<String>();
    settings.htmlBoardPort = ports[0];
    Zashboard.getSecret = () {
      requested.complete();
      return gate.future;
    };
    final first = Zashboard.start();
    await requested.future.timeout(const Duration(seconds: 3));
    settings.htmlBoardPort = ports[1];
    Zashboard.getSecret = () async => 'test-secret';
    final second = await Zashboard.start();
    expect(Uri.parse(second.data!).port, ports[1]);
    gate.complete('test-secret');
    expect((await first).handled, isTrue);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);
  });

  test('failed close is reported and can be retried', () async {
    final ports = await reserveDistinctPorts();
    late FailingCloseServer server;
    Zashboard.bindServer = (address, port) async {
      server = FailingCloseServer(await HttpServer.bind(address, port));
      return server;
    };
    SettingManager.getConfig().htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    await expectLater(Zashboard.stop(), throwsStateError);
    expect(await canBind(ports[0]), isFalse);
    server.failClose = false;
    await Zashboard.stop();
    expect(await canBind(ports[0]), isTrue);
  });

  test('start retries a failed stop before reusing the same port', () async {
    final ports = await reserveDistinctPorts();
    late FailingCloseServer previous;
    var firstBind = true;
    Zashboard.bindServer = (address, port) async {
      final server = await HttpServer.bind(address, port);
      if (firstBind) {
        firstBind = false;
        previous = FailingCloseServer(server);
        return previous;
      }
      return server;
    };
    SettingManager.getConfig().htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    await expectLater(Zashboard.stop(), throwsStateError);
    previous.failClose = false;
    final restarted = await Zashboard.start();
    expect(restarted.error, isNull);
    expect(Uri.parse(restarted.data!).port, ports[0]);
  });

  test('start cleans up a failed stop before binding another port', () async {
    final ports = await reserveDistinctPorts();
    late FailingCloseServer previous;
    Zashboard.bindServer = (address, port) async {
      final server = await HttpServer.bind(address, port);
      if (port == ports[0]) {
        previous = FailingCloseServer(server);
        return previous;
      }
      return server;
    };
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    await expectLater(Zashboard.stop(), throwsStateError);
    previous.failClose = false;
    settings.htmlBoardPort = ports[1];
    expect((await Zashboard.start()).error, isNull);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);
  });

  test('concurrent stops wait for the same server to close', () async {
    final ports = await reserveDistinctPorts();
    final gate = Completer<void>();
    Zashboard.bindServer = (address, port) async =>
        DeferredCloseServer(await HttpServer.bind(address, port), gate.future);
    SettingManager.getConfig().htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    final first = Zashboard.stop();
    var secondFinished = false;
    final second = Zashboard.stop().then((_) => secondFinished = true);
    try {
      await Future<void>.delayed(Duration.zero);
      expect(secondFinished, isFalse);
      expect(await canBind(ports[0]), isFalse);
    } finally {
      gate.complete();
    }
    await Future.wait([first, second]);
    expect(await canBind(ports[0]), isTrue);
  });

  test('a second stop retries a failed in-flight close', () async {
    final ports = await reserveDistinctPorts();
    final gate = Completer<void>();
    late FailOnceCloseServer server;
    Zashboard.bindServer = (address, port) async {
      server = FailOnceCloseServer(
        await HttpServer.bind(address, port),
        gate.future,
      );
      return server;
    };
    SettingManager.getConfig().htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    final first = Zashboard.stop();
    final failure = expectLater(first, throwsStateError);
    final second = Zashboard.stop();
    gate.complete();
    await failure;
    await second;
    expect(server.closeCalls, 2);
    expect(await canBind(ports[0]), isTrue);
  });

  test('stop during rebind closes each listener once', () async {
    final ports = await reserveDistinctPorts();
    final gate = Completer<void>();
    late DeferredCloseServer previous;
    late ObservedCloseServer candidate;
    Zashboard.bindServer = (address, port) async {
      final server = await HttpServer.bind(address, port);
      if (port == ports[0]) {
        previous = DeferredCloseServer(server, gate.future);
        return previous;
      }
      candidate = ObservedCloseServer(server);
      return candidate;
    };
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    settings.htmlBoardPort = ports[1];
    final rebinding = Zashboard.start();
    await previous.closeStarted.future.timeout(const Duration(seconds: 3));
    final stopping = Zashboard.stop();
    try {
      await candidate.closed.future.timeout(const Duration(seconds: 3));
      expect(await canBind(ports[1]), isTrue);
      expect(previous.closeCalls, 1);
    } finally {
      gate.complete();
    }
    await stopping;
    expect((await rebinding).handled, isTrue);
    expect(await canBind(ports[0]), isTrue);
  });

  test('an older start cannot return a URL while rebind closes it', () async {
    final ports = await reserveDistinctPorts();
    final closeGate = Completer<void>();
    final secretGate = Completer<String>();
    final secretStarted = Completer<void>();
    late DeferredCloseServer previous;
    Zashboard.bindServer = (address, port) async {
      final server = await HttpServer.bind(address, port);
      if (port == ports[0]) {
        previous = DeferredCloseServer(server, closeGate.future);
        return previous;
      }
      return server;
    };
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    Zashboard.getSecret = () {
      secretStarted.complete();
      return secretGate.future;
    };
    final oldStart = Zashboard.start();
    await secretStarted.future.timeout(const Duration(seconds: 3));
    settings.htmlBoardPort = ports[1];
    Zashboard.getSecret = () async => 'test-secret';
    final rebind = Zashboard.start();
    await previous.closeStarted.future.timeout(const Duration(seconds: 3));
    secretGate.complete('test-secret');
    try {
      expect((await oldStart).handled, isTrue);
    } finally {
      closeGate.complete();
    }
    expect((await rebind).error, isNull);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);
  });

  test('cancelled bind failure does not report an error', () async {
    final gate = Completer<void>();
    final started = Completer<void>();
    Zashboard.bindServer = (_, __) async {
      started.complete();
      await gate.future;
      throw const SocketException('test bind failure');
    };
    final start = Zashboard.start();
    await started.future.timeout(const Duration(seconds: 3));
    await Zashboard.stop();
    gate.complete();
    final result = await start;
    expect(result.handled, isTrue);
    expect(result.error, isNull);
  });

  test('cancelled secret failure does not report an error', () async {
    final ports = await reserveDistinctPorts();
    final gate = Completer<String>();
    final started = Completer<void>();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    Zashboard.getSecret = () {
      started.complete();
      return gate.future;
    };
    final start = Zashboard.start();
    await started.future.timeout(const Duration(seconds: 3));
    await Zashboard.stop();
    gate.completeError(StateError('test secret failure'));
    final result = await start;
    expect(result.handled, isTrue);
    expect(result.error, isNull);
  });

  test('a cancelled candidate with a failed close can be retried', () async {
    final ports = await reserveDistinctPorts();
    final started = Completer<void>();
    final gate = Completer<void>();
    late FailingCloseServer candidate;
    Zashboard.bindServer = (address, port) async {
      started.complete();
      await gate.future;
      candidate = FailingCloseServer(await HttpServer.bind(address, port));
      return candidate;
    };
    SettingManager.getConfig().htmlBoardPort = ports[0];
    final start = Zashboard.start();
    await started.future.timeout(const Duration(seconds: 3));
    await Zashboard.stop().timeout(const Duration(seconds: 3));
    gate.complete();
    expect((await start).error, isNotNull);
    expect(await canBind(ports[0]), isFalse);
    candidate.failClose = false;
    await Zashboard.stop();
    expect(await canBind(ports[0]), isTrue);
  });

  test('a failed obsolete close does not block an active panel', () async {
    final ports = await reserveDistinctPorts();
    final started = Completer<void>();
    final gate = Completer<void>();
    late FailingCloseServer obsolete;
    Zashboard.bindServer = (address, port) async {
      if (port == ports[0]) {
        started.complete();
        await gate.future;
        obsolete = FailingCloseServer(await HttpServer.bind(address, port));
        return obsolete;
      }
      return HttpServer.bind(address, port);
    };
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    final oldStart = Zashboard.start();
    await started.future.timeout(const Duration(seconds: 3));
    await Zashboard.stop();
    settings.htmlBoardPort = ports[1];
    expect((await Zashboard.start()).error, isNull);
    gate.complete();
    expect((await oldStart).error, isNotNull);
    try {
      final current = await Zashboard.start();
      expect(current.error, isNull);
      expect(Uri.parse(current.data!).port, ports[1]);
    } finally {
      obsolete.failClose = false;
    }
  });

  test('failed close during rebind releases the new candidate', () async {
    final ports = await reserveDistinctPorts();
    late FailingCloseServer previous;
    Zashboard.bindServer = (address, port) async {
      final server = await HttpServer.bind(address, port);
      if (port == ports[0]) {
        previous = FailingCloseServer(server);
        return previous;
      }
      return server;
    };
    final settings = SettingManager.getConfig();
    settings.htmlBoardPort = ports[0];
    expect((await Zashboard.start()).error, isNull);
    settings.htmlBoardPort = ports[1];
    expect((await Zashboard.start()).error, isNotNull);
    expect(await canBind(ports[0]), isFalse);
    expect(await canBind(ports[1]), isTrue);
    previous.failClose = false;
    expect((await Zashboard.start()).error, isNull);
    expect(await canBind(ports[0]), isTrue);
    expect(await canBind(ports[1]), isFalse);
  });

  test('secret lookup errors do not block later starts and stops', () async {
    final ports = await reserveDistinctPorts();
    SettingManager.getConfig().htmlBoardPort = ports[0];
    Zashboard.getSecret = () async => throw StateError('test failure');
    await expectLater(Zashboard.start(), throwsStateError);
    await Zashboard.stop().timeout(const Duration(seconds: 3));
    expect(await canBind(ports[0]), isTrue);
    Zashboard.getSecret = () async => 'test-secret';
    expect((await Zashboard.start()).error, isNull);
  });
}
