import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Night mode + theme skins + persistent settings. Reads/writes through
/// SharedPreferences so the user's preference survives a reload. The
/// existing [AppTheme.light] stays the default; dark + alternate skins are
/// added here so the "Settings" screen can swap them live.
class ThemeService extends ChangeNotifier {
  ThemeService() {
    _load();
  }

  static const _modeKey = 'theme_mode';
  static const _skinKey = 'theme_skin';

  ThemeMode _mode = ThemeMode.light;
  ThemeSkin _skin = ThemeSkin.civic;

  ThemeMode get mode => _mode;
  ThemeSkin get skin => _skin;

  ThemeData get lightTheme => _theme(false);
  ThemeData get darkTheme => _theme(true);
  ThemeData get themeData => _theme(_mode == ThemeMode.dark);

  ThemeData _theme(bool isDark) {
    switch (_skin) {
      case ThemeSkin.civic:
        return isDark ? _darkCivic : _lightCivic;
      case ThemeSkin.ocean:
        return isDark ? _darkOcean : _lightOcean;
      case ThemeSkin.forest:
        return isDark ? _darkForest : _lightForest;
      case ThemeSkin.sunset:
        return isDark ? _darkSunset : _lightSunset;
    }
  }

  bool _disposed = false;
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> setMode(ThemeMode m) async {
    _mode = m;
    if (!_disposed) notifyListeners();
    try {
      await _save();
    } catch (_) {}
  }

  Future<void> setSkin(ThemeSkin s) async {
    _skin = s;
    if (!_disposed) notifyListeners();
    try {
      await _save();
    } catch (_) {}
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final modeIdx = prefs.getInt(_modeKey) ?? 0;
      final skinIdx = prefs.getInt(_skinKey) ?? 0;
      _mode = ThemeMode
          .values[modeIdx.clamp(0, ThemeMode.values.length - 1).toInt()];
      _skin = ThemeSkin
          .values[skinIdx.clamp(0, ThemeSkin.values.length - 1).toInt()];
      if (!_disposed) notifyListeners();
    } catch (_) {}
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_modeKey, _mode.index);
    await prefs.setInt(_skinKey, _skin.index);
  }

  // ---- light themes ----
  static ThemeData get _lightCivic => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
      );

  static ThemeData get _lightOcean => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006064),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFE0F2F1),
      );

  static ThemeData get _lightForest => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFE8F5E9),
      );

  static ThemeData get _lightSunset => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE65100),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF3E0),
      );

  // ---- dark themes ----
  static ThemeData get _darkCivic => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
      );

  static ThemeData get _darkOcean => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006064),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1B1B),
      );

  static ThemeData get _darkForest => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1B0D),
      );

  static ThemeData get _darkSunset => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE65100),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1B0D00),
      );
}

enum ThemeSkin { civic, ocean, forest, sunset }

extension ThemeSkinExt on ThemeSkin {
  String get label {
    switch (this) {
      case ThemeSkin.civic:
        return 'Civic Teal';
      case ThemeSkin.ocean:
        return 'Ocean Blue';
      case ThemeSkin.forest:
        return 'Forest Green';
      case ThemeSkin.sunset:
        return 'Sunset Orange';
    }
  }

  IconData get icon {
    switch (this) {
      case ThemeSkin.civic:
        return Icons.flag;
      case ThemeSkin.ocean:
        return Icons.water;
      case ThemeSkin.forest:
        return Icons.forest;
      case ThemeSkin.sunset:
        return Icons.wb_sunny;
    }
  }
}
