import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/network/connectivity_checker.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_debug_controls.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';

typedef AssetStringLoader = Future<String> Function();

/// Dio [HttpClientAdapter] implementing the Notice 101 Mock API backed by
/// `assets/mock/notices.json`, with in-memory read-flag tracking and
/// [NoticeLocalStorage] hydration on startup.
///
/// Supported endpoints:
/// - `GET /notices`
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread`
/// - `POST /notices/read-all`
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required NoticeLocalStorage localStorage,
    required ConnectivityChecker connectivityChecker,
    required MockNoticeDebugControls debugControls,
    AssetStringLoader? assetLoader,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 450),
  }) : _localStorage = localStorage,
       _connectivityChecker = connectivityChecker,
       _debugControls = debugControls,
       _assetLoader =
           assetLoader ??
           (() => rootBundle.loadString('assets/mock/notices.json'));

  final NoticeLocalStorage _localStorage;
  final ConnectivityChecker _connectivityChecker;
  final MockNoticeDebugControls _debugControls;
  final AssetStringLoader _assetLoader;

  /// Delay for `GET /notices` calls (5 seconds per assessment specification so
  /// skeleton loading is clearly visible).
  final Duration loadDelay;

  /// Delay for `POST` read-state mutations so optimistic updates and rollback
  /// transitions are realistic and observable.
  final Duration saveDelay;

  static final RegExp _markReadPattern = RegExp(r'^/notices/([^/]+)/read$');
  static final RegExp _markUnreadPattern = RegExp(r'^/notices/([^/]+)/unread$');

  List<Map<String, dynamic>>? _inMemoryNotices;

  /// Returns a snapshot of the current in-memory `{ id: isRead }` map.
  Map<String, bool> get currentReadFlags {
    final store = _inMemoryNotices;
    if (store == null) return const {};
    return {
      for (final item in store)
        item['id'] as String: item['is_read'] as bool? ?? false,
    };
  }

  /// Clears the in-memory store so the next request re-hydrates from the JSON
  /// fixture and local storage.
  void resetInMemoryStore() {
    _inMemoryNotices = null;
  }

  Future<List<Map<String, dynamic>>> _ensureHydrated() async {
    final existing = _inMemoryNotices;
    if (existing != null) {
      return existing;
    }

    final rawJson = await _assetLoader();
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = decoded['notices'] as List<dynamic>? ?? const [];
    final savedReadFlags = _localStorage.loadReadFlags();

    final hydrated = <Map<String, dynamic>>[];
    for (final entry in rawList) {
      final map = Map<String, dynamic>.from(entry as Map<String, dynamic>);
      final id = map['id'] as String;
      if (savedReadFlags.containsKey(id)) {
        map['is_read'] = savedReadFlags[id];
      }
      hydrated.add(map);
    }

    _inMemoryNotices = hydrated;
    return hydrated;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;

    // 1. Check real device connectivity so turning off internet shows Error.
    final isOnline = await _connectivityChecker.hasConnection();
    if (!isOnline) {
      final offlineDelay = loadDelay < const Duration(milliseconds: 300)
          ? loadDelay
          : const Duration(milliseconds: 300);
      if (offlineDelay > Duration.zero) {
        await Future<void>.delayed(offlineDelay);
      }
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection.',
      );
    }

    // 2. GET /notices or GET /notices?filter=unread
    if (method == 'GET' && path == '/notices') {
      if (loadDelay > Duration.zero) {
        await Future<void>.delayed(loadDelay);
      }

      if (_debugControls.consumeFailNextLoad()) {
        return _jsonResponse(503, {'error': 'simulated_load_failure'});
      }

      final store = await _ensureHydrated();
      final simulateEmpty = _debugControls.consumeSimulateEmpty();

      final filter = options.queryParameters['filter']?.toString();
      final filtered = store
          .where((item) {
            if (filter == 'unread') {
              return item['is_read'] != true;
            }
            return true;
          })
          .map(Map<String, dynamic>.from)
          .toList();

      // To manually verify the Empty State (Assessment Brief -> States -> 2. Empty State),
      // comment out the `filtered` branch below and return an empty list instead.
      final responseNotices = simulateEmpty
          ? <Map<String, dynamic>>[]
          : filtered;

      return _jsonResponse(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': responseNotices,
      });
    }

    // 3. POST /notices/read-all
    if (method == 'POST' && path == '/notices/read-all') {
      if (saveDelay > Duration.zero) {
        await Future<void>.delayed(saveDelay);
      }

      if (_debugControls.consumeFailNextSave()) {
        return _jsonResponse(503, {'error': 'simulated_save_failure'});
      }

      final store = await _ensureHydrated();
      var updatedCount = 0;
      for (final item in store) {
        if (item['is_read'] != true) {
          item['is_read'] = true;
          updatedCount++;
        }
      }

      return _jsonResponse(200, {'updated': updatedCount});
    }

    // 4. POST /notices/{id}/read
    final readMatch = _markReadPattern.firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      final id = readMatch.group(1)!;
      return _handleSingleReadMutation(id: id, isRead: true);
    }

    // 5. POST /notices/{id}/unread
    final unreadMatch = _markUnreadPattern.firstMatch(path);
    if (method == 'POST' && unreadMatch != null) {
      final id = unreadMatch.group(1)!;
      return _handleSingleReadMutation(id: id, isRead: false);
    }

    return _jsonResponse(404, {'error': 'route_not_found'});
  }

  Future<ResponseBody> _handleSingleReadMutation({
    required String id,
    required bool isRead,
  }) async {
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }

    if (_debugControls.consumeFailNextSave()) {
      return _jsonResponse(503, {'error': 'simulated_save_failure'});
    }

    final store = await _ensureHydrated();
    final index = store.indexWhere((item) => item['id'] == id);
    if (index == -1) {
      return _jsonResponse(404, {'error': 'notice_not_found'});
    }

    store[index]['is_read'] = isRead;
    return _jsonResponse(200, {'id': id, 'is_read': isRead});
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
