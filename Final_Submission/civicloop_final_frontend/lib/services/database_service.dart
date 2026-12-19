import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Device-local demo storage. Authentication records use the global namespace;
/// each registered account gets an isolated namespace for activity and points.
class DatabaseService {
  DatabaseService._(this._prefix);
  static final DatabaseService instance = DatabaseService._('civicloop_');
  factory DatabaseService.scoped(String accountId) =>
      DatabaseService._('civicloop_user_${accountId}_');

  final String _prefix;
  SharedPreferences? _prefs;
  Future<SharedPreferences>? _initFuture;
  static final Map<String, Object> _memory = {};

  String _key(String key) => '$_prefix$key';

  Future<void> init() async {
    if (_prefs == null) {
      _initFuture ??= SharedPreferences.getInstance();
      try {
        _prefs = await _initFuture;
      } catch (_) {}
    }
  }

  Future<void> setString(String key, String value) async {
    await init();
    _memory[_key(key)] = value;
    try {
      await _prefs?.setString(_key(key), value);
    } catch (_) {}
  }

  /// Credentials and sessions must really reach persistent storage.
  Future<void> setStringDurable(String key, String value) async {
    await init();
    final prefs = _prefs;
    if (prefs == null || !await prefs.setString(_key(key), value)) {
      throw StateError('Local storage unavailable');
    }
    _memory[_key(key)] = value;
  }

  Future<String?> getString(String key) async {
    await init();
    return _memory[_key(key)] as String? ?? _prefs?.getString(_key(key));
  }

  Future<void> setInt(String key, int value) async {
    await init();
    _memory[_key(key)] = value;
    try {
      await _prefs?.setInt(_key(key), value);
    } catch (_) {}
  }

  Future<int?> getInt(String key) async {
    await init();
    return _memory[_key(key)] as int? ?? _prefs?.getInt(_key(key));
  }

  Future<void> setBool(String key, bool value) async {
    await init();
    _memory[_key(key)] = value;
    try {
      await _prefs?.setBool(_key(key), value);
    } catch (_) {}
  }

  Future<bool?> getBool(String key) async {
    await init();
    return _memory[_key(key)] as bool? ?? _prefs?.getBool(_key(key));
  }

  Future<void> setStringList(String key, List<String> value) async {
    await init();
    _memory[_key(key)] = List<String>.of(value);
    try {
      await _prefs?.setStringList(_key(key), value);
    } catch (_) {}
  }

  Future<List<String>?> getStringList(String key) async {
    await init();
    final result =
        _memory[_key(key)] as List<String>? ?? _prefs?.getStringList(_key(key));
    return result == null ? null : List<String>.of(result);
  }

  Future<void> setJson(String key, Map<String, dynamic> value) =>
      setString(key, jsonEncode(value));

  Future<void> setJsonDurable(String key, Map<String, dynamic> value) =>
      setStringDurable(key, jsonEncode(value));

  Future<Map<String, dynamic>?> getJson(String key) async {
    final s = await getString(key);
    if (s == null) return null;
    final parsed = jsonDecode(s);
    return parsed is Map<String, dynamic> ? parsed : null;
  }

  Future<void> remove(String key) async {
    await init();
    _memory.remove(_key(key));
    try {
      await _prefs?.remove(_key(key));
    } catch (_) {}
  }

  Future<void> removeDurable(String key) async {
    await init();
    final prefs = _prefs;
    if (prefs == null || !await prefs.remove(_key(key))) {
      throw StateError('Local storage unavailable');
    }
    _memory.remove(_key(key));
  }

  /// Clear activity only, not credentials, active session or other accounts.
  Future<void> clearAll() async {
    await init();
    bool belongs(String key) {
      if (!key.startsWith(_prefix)) return false;
      if (_prefix == 'civicloop_') {
        return !key.startsWith('civicloop_auth_') &&
            !key.startsWith('civicloop_user_');
      }
      return true;
    }

    _memory.removeWhere((key, _) => belongs(key));
    final prefs = _prefs;
    if (prefs == null) return;
    for (final key in prefs.getKeys().where(belongs).toList()) {
      await prefs.remove(key);
    }
  }
}
