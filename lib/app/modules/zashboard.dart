// ignore_for_file: empty_catches, unused_catch_stack

import 'dart:io';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/runtime/return_result.dart';
import 'package:karing/app/utils/clash_api.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;

class Zashboard {
  static HttpServer? _server;
  @visibleForTesting
  static Future<String> Function() getSecret = ClashApi.getSecret;
  @visibleForTesting
  static Future<HttpServer> Function(String, int) bindServer = HttpServer.bind;
  static int _generation = 0;
  static Future<void> _lifecycle = Future<void>.value();
  static Future<void>? _stopping;
  static Set<HttpServer> _stoppingServers = {};
  static final Set<HttpServer> _pendingClose = {};
  static final Set<HttpServer> _candidates = {};
  static final Map<HttpServer, Future<void>> _closing = {};

  static Future<void> _closeServer(HttpServer server) {
    final ongoing = _closing[server];
    if (ongoing != null) return ongoing;
    final closed = () async {
      try {
        await server.close();
        _pendingClose.remove(server);
      } catch (_) {
        _pendingClose.add(server);
        rethrow;
      }
    }();
    _closing[server] = closed;
    closed.then<void>(
      (_) {
        _closing.remove(server);
      },
      onError: (Object _, StackTrace __) {
        _closing.remove(server);
      },
    );
    return closed;
  }

  static Future<ReturnResultError?> _discardCandidate(HttpServer server) async {
    if (!_candidates.remove(server)) return null;
    try {
      await _closeServer(server);
      return null;
    } catch (err) {
      return ReturnResultError(err.toString());
    }
  }

  static Future<T> _serialize<T>(Future<T> Function() operation) {
    final result = _lifecycle.then((_) => operation());
    // A failed operation must not prevent later starts or stops.
    _lifecycle = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return result;
  }

  static Future<String> getUrl({int? panelPort}) async {
    String secret = await getSecret();
    var settingConfig = SettingManager.getConfig();
    return 'http://127.0.0.1:${panelPort ?? settingConfig.htmlBoardPort}?hostname=127.0.0.1&port=${settingConfig.proxy.controlPort}&secret=$secret';
  }

  static Future<ReturnResult<String>> start() async {
    final generation = _generation;
    final result = await _serialize<ReturnResult<HttpServer>>(() async {
      if (generation != _generation) {
        return ReturnResult(handled: true);
      }
      final port = SettingManager.getConfig().htmlBoardPort;
      final current = _server;
      if (current != null &&
          current.port == port &&
          !_pendingClose.contains(current)) {
        return ReturnResult(data: current);
      }
      for (final server in _pendingClose.toList()) {
        try {
          await _closeServer(server);
        } catch (err, stacktrace) {
          if (generation != _generation) return ReturnResult(handled: true);
          return ReturnResult(error: ReturnResultError(err.toString()));
        }
        if (identical(_server, server)) _server = null;
        if (generation != _generation) return ReturnResult(handled: true);
      }
      final previous = _server;
      if (previous != null && previous.port == port) {
        return ReturnResult(data: previous);
      }

      late HttpServer candidate;
      try {
        candidate = await bindServer("127.0.0.1", port);
      } catch (err, stacktrace) {
        if (generation != _generation) return ReturnResult(handled: true);
        return ReturnResult(error: ReturnResultError(err.toString()));
      }
      _candidates.add(candidate);
      if (generation != _generation) {
        final error = await _discardCandidate(candidate);
        return error == null
            ? ReturnResult(handled: true)
            : ReturnResult(error: error);
      }
      try {
        if (previous != null) {
          if (identical(_server, previous)) _server = null;
          await _closeServer(previous);
        }
      } catch (err, stacktrace) {
        if (generation == _generation && _server == null) _server = previous;
        final cleanupError = await _discardCandidate(candidate);
        if (cleanupError != null) return ReturnResult(error: cleanupError);
        if (generation != _generation) return ReturnResult(handled: true);
        return ReturnResult(error: ReturnResultError(err.toString()));
      }
      if (generation != _generation) {
        final error = await _discardCandidate(candidate);
        return error == null
            ? ReturnResult(handled: true)
            : ReturnResult(error: error);
      }
      _candidates.remove(candidate);
      _server = candidate;
      candidate.listen((req) async {
        try {
          if (req.method == "GET") {
            String resPath = path
                .normalize(req.requestedUri.path)
                .replaceFirst(RegExp(r'^[/\\]+'), '')
                .replaceAll("\\", "/");
            if (resPath.isEmpty) {
              resPath = 'index.html';
            }
            if (resPath.startsWith('.') ||
                resPath.contains('${path.separator}..')) {
              req.response
                ..statusCode = HttpStatus.forbidden
                ..close();
              return;
            }

            final mime = lookupMimeType(resPath) ?? 'text/plain';
            final data = await rootBundle.load("assets/zashboard/$resPath");

            req.response.headers.add('Content-Type', '$mime; charset=utf-8');
            req.response.add(data.buffer.asUint8List());
            req.response.close();
          } else {
            req.response.statusCode = HttpStatus.methodNotAllowed;
            req.response.close();
          }
        } catch (err, stacktrace) {
          req.response.statusCode = HttpStatus.notFound;
          req.response.close();
        }
      });

      return ReturnResult(data: candidate);
    });
    if (result.error != null) {
      return ReturnResult(error: result.error);
    }
    if (result.handled == true) {
      return ReturnResult(handled: true);
    }
    final server = result.data!;
    try {
      final url = await getUrl(panelPort: server.port);
      if (generation != _generation || !identical(_server, server)) {
        return ReturnResult(handled: true);
      }
      return ReturnResult(data: url);
    } catch (err, stacktrace) {
      if (generation != _generation || !identical(_server, server)) {
        return ReturnResult(handled: true);
      }
      Error.throwWithStackTrace(err, stacktrace);
    }
  }

  static Future<void> stop() {
    _generation++;
    final servers = <HttpServer>{
      ..._pendingClose,
      ..._candidates,
      ..._closing.keys,
    };
    _pendingClose.clear();
    _candidates.clear();
    if (_server != null) {
      servers.add(_server!);
      _server = null;
    }
    final previousStop = _stopping;
    final previousServers = _stoppingServers;
    if (previousStop != null) servers.removeAll(previousServers);
    _stoppingServers = {...previousServers, ...servers};
    final closed = () async {
      if (previousStop != null) {
        try {
          await previousStop;
        } catch (_) {
          // Retry resources retained by the previous stop.
          servers.addAll(_pendingClose);
          _pendingClose.clear();
        }
      }
      Object? firstError;
      StackTrace? firstStack;
      await Future.wait(
        servers.map((server) async {
          try {
            await _closeServer(server);
          } catch (err, stacktrace) {
            firstError ??= err;
            firstStack ??= stacktrace;
          }
        }),
      );
      if (firstError != null) {
        Error.throwWithStackTrace(firstError!, firstStack!);
      }
    }();
    _stopping = closed;
    closed.then<void>(
      (_) {
        if (identical(_stopping, closed)) {
          _stopping = null;
          _stoppingServers = {};
        }
      },
      onError: (Object _, StackTrace __) {
        if (identical(_stopping, closed)) {
          _stopping = null;
          _stoppingServers = {};
        }
      },
    );
    // An invalidated bind must not block VPN shutdown or later starts.
    _lifecycle = closed.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return closed;
  }
}
