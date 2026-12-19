import 'package:flutter/material.dart';

import 'models/models.dart';

/// CivicLoop design tokens. Civic / environmental palette: teal primary with
/// an accent green. Both feature modules read from here so the app stays
/// visually consistent.
class AppTheme {
  static const Color primary = Color(0xFF00796B); // teal 800
  static const Color primaryDark = Color(0xFF004D40);
  static const Color accent = Color(0xFF2E7D32); // environmental green
  static const Color surface = Colors.white;
  static const Color bg = Color(0xFFF5F7F6);

  static ThemeData get light {
    const seed = primary;
    final base = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed),
      scaffoldBackgroundColor: bg,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: base.colorScheme.surface,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
    );
  }

  static Color severityColor(int order) {
    switch (order) {
      case 3:
        return Colors.red.shade600;
      case 2:
        return Colors.orange.shade700;
      case 1:
        return Colors.amber.shade800;
      default:
        return Colors.green.shade700;
    }
  }

  static Color statusColor(ProblemStatus s) {
    switch (s) {
      case ProblemStatus.open:
        return Colors.red.shade600;
      case ProblemStatus.inProgress:
        return Colors.amber.shade800;
      case ProblemStatus.solved:
        return accent;
    }
  }
}
