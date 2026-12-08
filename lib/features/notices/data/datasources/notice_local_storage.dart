import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read/unread flags in [SharedPreferences] so read state
/// survives full app restarts.
class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const _storageKey = 'notice_101_read_flags_v1';

  final SharedPreferences _prefs;

  /// Returns previously saved `{ noticeId: isRead }` overrides.
  Map<String, bool> loadReadFlags() {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return {};
      }
      final result = <String, bool>{};
      for (final entry in decoded.entries) {
        if (entry.value is bool) {
          result[entry.key] = entry.value as bool;
        }
      }
      return result;
    } catch (_) {
      return {};
    }
  }

  /// Saves a single notice's read flag while keeping other persisted flags.
  Future<void> saveReadFlag(String id, {required bool isRead}) async {
    final current = loadReadFlags();
    current[id] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  /// Saves multiple read flags atomically.
  Future<void> saveReadFlags(Map<String, bool> flags) async {
    final current = loadReadFlags()..addAll(flags);
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  /// Clears all locally persisted read overrides.
  Future<void> clear() async {
    await _prefs.remove(_storageKey);
  }
}
