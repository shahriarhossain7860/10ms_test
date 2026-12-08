import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const _storageKey = 'notice_101_read_flags_v1';

  final SharedPreferences _prefs;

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

  Future<void> saveReadFlag(String id, {required bool isRead}) async {
    final current = loadReadFlags();
    current[id] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  Future<void> saveReadFlags(Map<String, bool> flags) async {
    final current = loadReadFlags()..addAll(flags);
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  Future<void> clear() async {
    await _prefs.remove(_storageKey);
  }
}
