import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/mock_data.dart';
import '../core/models/models.dart';
import 'database_service.dart';
import 'civic_api.dart';

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthSession {
  const AuthSession({
    required this.id,
    required this.profile,
    required this.database,
    required this.points,
    required this.xp,
    this.isDemo = false,
  });

  final String id;
  final UserProfile profile;
  final DatabaseService database;
  final int points;
  final int xp;
  final bool isDemo;
}

class AuthService extends ChangeNotifier {
  AuthService({
    DatabaseService? store,
    int passwordIterations = 120000,
  }) : _store = store ?? DatabaseService.instance;

  final DatabaseService _store;
  final CivicApi _api = CivicApi.instance;

  final FlutterSecureStorage _secureStorage =
      FlutterSecureStorage();

  static const _tokenKey =
      'civicloop_server_token_v1_${CivicApi.baseUrl}';

  static const _sessionKey = 'auth_session_v1';
  static const _demoId = 'demo';

  AuthSession? _session;

  AuthSession? get session => _session;

  bool _loading = true;

  bool get loading => _loading;

  bool _busy = false;
  bool _disposed = false;

  static String normalizeEmail(String email) =>
      email.trim().toLowerCase();

  static bool validEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
          .hasMatch(normalizeEmail(email)) &&
      email.length <= 254;

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  int _asInt(dynamic value, [int fallback = 0]) {
    if (value is num) return value.toInt();

    return int.tryParse(value?.toString() ?? '') ??
        fallback;
  }

  String _text(dynamic value) =>
      value?.toString() ?? '';

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    throw const AuthException(
      'Invalid response from CivicLoop server.',
    );
  }

  AuthSession _sessionFor(Map<String, dynamic> account) {
    final id = _text(account['id']);

    if (id.isEmpty) {
      throw const AuthException(
        'Server did not return a valid user ID.',
      );
    }

    final points = _asInt(account['points']);
    final xp = _asInt(account['xp']);

    final categoryName =
        _text(account['category']).toLowerCase();

    final category = UserCategory.values.firstWhere(
      (c) => c.name.toLowerCase() == categoryName,
      orElse: () => UserCategory.citizen,
    );

    final profile = UserProfile(
      name: _text(account['name']),
      email: _text(account['email']),
      category: category,
      city: _text(account['city']),
      neighbourhood: _text(account['neighbourhood']),
      points: points,
      rank: _asInt(account['rank'], 1),
      bio: _text(account['bio']),
    );

    return AuthSession(
      id: id,
      profile: profile,
      database: DatabaseService.scoped(id),
      points: points,
      xp: xp,
    );
  }

  Future<void> _startSession(dynamic response) async {
    final data = _asMap(response);
    final token = _text(data['access_token']);
    final account = _asMap(data['user']);

    if (token.isEmpty) {
      throw const AuthException(
        'Server did not return an authentication token.',
      );
    }

    final newSession = _sessionFor(account);

    _api.setToken(token);

    try {
      await _secureStorage.write(
        key: _tokenKey,
        value: token,
      );
    } catch (_) {
      try {
        await _api.request('logout');
      } catch (_) {}

      _api.clearToken();

      throw const AuthException(
        'Could not securely save the session. '
        'Please sign in again.',
      );
    }

    await _store.remove(_sessionKey);

    _session = newSession;
    _notify();
  }

  Future<AuthSession> _fetchCurrentUser() async {
    final response = await _api.request('me');
    final data = _asMap(response);

    final account = data['user'] is Map
        ? _asMap(data['user'])
        : data;

    return _sessionFor(account);
  }

  Future<void> restore() async {
    try {
      await _store.init();

      final token = await _secureStorage.read(
        key: _tokenKey,
      );

      if (token != null && token.isNotEmpty) {
        _api.setToken(token);

        try {
          _session = await _fetchCurrentUser();
        } on CivicApiException catch (e) {
          _api.clearToken();

          if (e.status == 401) {
            await _secureStorage.delete(
              key: _tokenKey,
            );
          }

          _session = null;
        }
      } else {
        final localSession =
            await _store.getString(_sessionKey);

        if (localSession == _demoId) {
          _session = await _demoSession();
        } else {
          await _store.remove(_sessionKey);
        }
      }
    } catch (_) {
      _api.clearToken();
      _session = null;
    } finally {
      _loading = false;
      _notify();
    }
  }

  Future<void> _action(
    Future<void> Function() work,
  ) async {
    if (_busy) {
      throw const AuthException(
        'Please wait for the current request.',
      );
    }

    _busy = true;

    try {
      await work();
    } on AuthException {
      rethrow;
    } on CivicApiException catch (e) {
      throw AuthException(e.message);
    } catch (_) {
      throw const AuthException(
        'Unable to complete authentication. '
        'Please try again.',
      );
    } finally {
      _busy = false;
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String city,
    required String neighbourhood,
    required UserCategory category,
    String bio = '',
  }) =>
      _action(() async {
        final normalized = normalizeEmail(email);

        if (name.trim().length < 2 ||
            !validEmail(normalized) ||
            city.trim().isEmpty ||
            neighbourhood.trim().isEmpty) {
          throw const AuthException(
            'Enter a valid name, email, city '
            'and neighbourhood.',
          );
        }

        if (password.length < 8 ||
            password.length > 128) {
          throw const AuthException(
            'Use a password between 8 and 128 characters.',
          );
        }

        final response = await _api.request(
          'register',
          authenticated: false,
          payload: {
            'name': name.trim(),
            'email': normalized,
            'password': password,
            'city': city.trim(),
            'neighbourhood': neighbourhood.trim(),
            'category': category.name,
            'bio': bio.trim(),
          },
        );

        await _startSession(response);
      });

  Future<void> login(
    String email,
    String password,
  ) =>
      _action(() async {
        final normalized = normalizeEmail(email);

        if (!validEmail(normalized) ||
            password.isEmpty ||
            password.length > 128) {
          throw const AuthException(
            'Enter a valid email and password.',
          );
        }

        final response = await _api.request(
          'login',
          authenticated: false,
          payload: {
            'email': normalized,
            'password': password,
          },
        );

        await _startSession(response);
      });

  Future<AuthSession> _demoSession() async {
    final progress =
        await _store.getJson('civic_progress');

    return AuthSession(
      id: _demoId,
      profile: Mock.user,
      database: _store,
      points: progress?['points'] as int? ??
          Mock.user.points,
      xp: progress?['xp'] as int? ?? 0,
      isDemo: true,
    );
  }

  Future<void> enterDemo() => _action(() async {
        if (_api.isAuthenticated) {
          throw const AuthException(
            'Please sign out before entering demo mode.',
          );
        }

        await _secureStorage.delete(
          key: _tokenKey,
        );

        _api.clearToken();

        await _store.setString(
          _sessionKey,
          _demoId,
        );

        _session = await _demoSession();

        _notify();
      });

  Future<void> logout() => _action(() async {
        if (_session?.isDemo != true &&
            _api.isAuthenticated) {
          try {
            await _api.request('logout');
          } on CivicApiException catch (e) {
            if (e.status != 401) rethrow;
          }
        }

        await _secureStorage.delete(
          key: _tokenKey,
        );

        await _store.remove(_sessionKey);

        _api.clearToken();

        _session = null;

        _notify();
      });

  Future<void> updateProfile(
    UserProfile profile,
  ) =>
      _action(() async {
        final current = _session;

        if (current == null || current.isDemo) {
          return;
        }

        await _api.request(
          'profile',
          payload: {
            'name': profile.name.trim(),
            'city': profile.city.trim(),
            'neighbourhood':
                profile.neighbourhood.trim(),
            'bio': profile.bio.trim(),
          },
        );

        _session = await _fetchCurrentUser();

        _notify();
      });

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}