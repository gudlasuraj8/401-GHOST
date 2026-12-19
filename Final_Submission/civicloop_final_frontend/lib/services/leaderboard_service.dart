import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/models/models.dart';
import '../core/mock_data.dart';
import 'service_base.dart';

/// Leaderboard calculation and fetching. The real path queries a ranking
/// service; offline it returns the deterministic mock leaderboard plus the
/// current user's position so the leaderboard is always populated.
class LeaderboardService {
  LeaderboardService({ServiceConfig? config})
      : config = config ?? defaultConfig;
  final ServiceConfig config;

  Future<List<LeaderRow>> fetchGlobal({int limit = 100}) async {
    if (config.hasBackend) {
      try {
        final res = await http.get(
          Uri.parse(config.url('/leaderboard?limit=$limit')),
        );
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list.map(_fromJson).toList();
        }
      } catch (_) {}
    }
    return Mock.leaderboard;
  }

  Future<LeaderRow?> getMyRow() async {
    // In a real app this would come from /leaderboard/me. Offline we derive
    // it from the mock data so the user always sees their rank.
    final rows = await fetchGlobal();
    return rows.firstWhere(
      (r) => r.name == Mock.user.name,
      orElse: () => LeaderRow(
        999,
        Mock.user.name,
        Mock.user.neighbourhood,
        Mock.user.points,
      ),
    );
  }

  Future<List<LeaderRow>> fetchNeighbourhood(String neighbourhood) async {
    if (config.hasBackend) {
      try {
        final res = await http.get(
          Uri.parse(config.url('/leaderboard/neighbourhood/$neighbourhood')),
        );
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list.map(_fromJson).toList();
        }
      } catch (_) {}
    }
    return Mock.leaderboard
        .where((r) => r.neighbourhood == neighbourhood)
        .toList();
  }

  LeaderRow _fromJson(Map<String, dynamic> m) {
    return LeaderRow(
      m['rank'] as int? ?? 999,
      m['name'] as String? ?? '',
      m['neighbourhood'] as String? ?? '',
      m['points'] as int? ?? 0,
    );
  }
}
