import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/mock_data.dart';
import '../core/models/models.dart';
import 'service_base.dart';
import 'database_service.dart';

/// Environmental / community impact tracking — the numbers behind the
/// "Impact" dashboard ring. Real path queries a metrics API; offline
/// it computes everything from the user's mock contributions and the static
/// dataset so the ring and stats are always meaningful.
class ImpactService {
  ImpactService({ServiceConfig? config, DatabaseService? db})
      : config = config ?? defaultConfig,
        db = db ?? DatabaseService.instance;
  final ServiceConfig config;
  final DatabaseService db;

  static const _reportCountKey = 'impact_reports';
  static const _scanCountKey = 'impact_scans';
  static const _eventCountKey = 'impact_events';
  static const _verifiedCountKey = 'impact_verified';

  Future<ImpactStats> getStats() async {
    if (config.hasBackend) {
      try {
        final res = await http.get(Uri.parse(config.url('/impact/stats')));
        if (res.statusCode == 200) {
          return _fromJson(Map<String, dynamic>.from(jsonDecode(res.body)));
        }
      } catch (_) {}
    }

    // ---- offline: compute from mock contributions + persistent counters ----
    final reports =
        await db.getInt(_reportCountKey) ?? Mock.contributions.length;
    final scans = await db.getInt(_scanCountKey) ?? 0;
    final events = await db.getInt(_eventCountKey) ?? 0;
    final verified = await db.getInt(_verifiedCountKey) ?? 0;

    // Rough conversion factors (configurable by a real backend).
    final kgCo2PerReport = 2.3; // estimated kg CO2e avoided per verified issue
    final kgWastePerScan = 0.4; // kg diverted per scan
    final treesEquivalent =
        (reports * kgCo2PerReport / 21.0).round(); // 21 kg CO2/tree/year

    return ImpactStats(
      reports: reports,
      wasteScans: scans,
      eventsJoined: events,
      reportsVerified: verified,
      co2SavedKg: (reports * kgCo2PerReport).toStringAsFixed(1),
      wasteDivertedKg: (scans * kgWastePerScan).toStringAsFixed(1),
      treesEquivalent: treesEquivalent,
    );
  }

  Future<void> recordReport() async {
    final c =
        (await db.getInt(_reportCountKey) ?? Mock.contributions.length) + 1;
    await db.setInt(_reportCountKey, c);
  }

  Future<void> recordScan() async {
    final c = (await db.getInt(_scanCountKey) ?? 0) + 1;
    await db.setInt(_scanCountKey, c);
  }

  Future<void> recordEvent() async {
    final c = (await db.getInt(_eventCountKey) ?? 0) + 1;
    await db.setInt(_eventCountKey, c);
  }

  Future<void> recordVerified() async {
    final c = (await db.getInt(_verifiedCountKey) ?? 0) + 1;
    await db.setInt(_verifiedCountKey, c);
  }

  ImpactStats _fromJson(Map<String, dynamic> m) {
    return ImpactStats(
      reports: m['reports'] as int? ?? 0,
      wasteScans: m['scans'] as int? ?? 0,
      eventsJoined: m['events'] as int? ?? 0,
      reportsVerified: m['verified'] as int? ?? 0,
      co2SavedKg: '${m['co2'] ?? '0.0'}',
      wasteDivertedKg: '${m['waste'] ?? '0.0'}',
      treesEquivalent: m['trees'] as int? ?? 0,
    );
  }
}

/// Aggregated impact numbers shown on the dashboard ring and stats tiles.
class ImpactStats {
  const ImpactStats({
    required this.reports,
    required this.wasteScans,
    required this.eventsJoined,
    required this.reportsVerified,
    required this.co2SavedKg,
    required this.wasteDivertedKg,
    required this.treesEquivalent,
  });

  final int reports;
  final int wasteScans;
  final int eventsJoined;
  final int reportsVerified;
  final String co2SavedKg;
  final String wasteDivertedKg;
  final int treesEquivalent;

  double get ringProgress {
    // A synthetic 0..1 based on combined activity.
    final score =
        reports * 10 + wasteScans * 5 + eventsJoined * 20 + reportsVerified * 8;
    return (score / 1000).clamp(0.0, 1.0).toDouble();
  }
}
