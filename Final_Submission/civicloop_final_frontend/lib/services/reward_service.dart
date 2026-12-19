import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../core/models/models.dart' as models;
import '../core/mock_data.dart';
import 'service_base.dart';

/// Points, badges, and rewards catalog + redemption. Real path talks to a
/// backend; offline it returns the deterministic mock catalogue so the
/// "Rewards" dashboard section is always populated.
class RewardService {
  RewardService({ServiceConfig? config}) : config = config ?? defaultConfig;
  final ServiceConfig config;

  Future<List<models.Reward>> fetchCatalog() async {
    if (config.hasBackend) {
      try {
        final res = await http.get(Uri.parse(config.url('/rewards')));
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list.map(_fromJson).toList();
        }
      } catch (_) {}
    }
    return Mock.rewards;
  }

  Future<bool> redeem(String rewardId, int userPoints) async {
    if (config.hasBackend) {
      try {
        final res = await http.post(
          Uri.parse(config.url('/rewards/$rewardId/redeem')),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'points': userPoints}),
        );
        return res.statusCode == 200;
      } catch (_) {}
    }
    // Offline: always succeed if the user has enough points.
    final reward = Mock.rewards.firstWhere(
      (r) => r.id == rewardId,
      orElse: () => Mock.rewards.first,
    );
    return userPoints >= reward.pointsCost;
  }

  Future<List<models.Badge>> fetchBadges() async {
    if (config.hasBackend) {
      try {
        final res = await http.get(Uri.parse(config.url('/badges')));
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list
              .map((m) => _badgeFromJson(m as Map<String, dynamic>))
              .toList();
        }
      } catch (_) {}
    }
    return Mock.user.badges as List<models.Badge>;
  }

  models.Reward _fromJson(Map<String, dynamic> m) {
    return models.Reward(
      id: m['id'] as String? ?? '',
      title: m['title'] as String? ?? '',
      pointsCost: m['points'] as int? ?? 0,
      description: m['description'] as String? ?? '',
      earned: m['earned'] as bool? ?? false,
    );
  }

  models.Badge _badgeFromJson(Map<String, dynamic> m) {
    return models.Badge(
      id: m['id'] as String? ?? '',
      name: m['name'] as String? ?? '',
      icon: _iconFrom('${m['icon'] ?? 'star'}'),
      earned: m['earned'] as bool? ?? false,
      description: m['description'] as String? ?? '',
    );
  }

  static IconData _iconFrom(String s) {
    if (s.contains('flag')) return Icons.flag;
    if (s.contains('star')) return Icons.stars;
    if (s.contains('eco') || s.contains('recycl')) return Icons.eco;
    if (s.contains('premium') || s.contains('point')) {
      return Icons.workspace_premium;
    }
    if (s.contains('celebrat') || s.contains('cleanup')) {
      return Icons.celebration;
    }
    return Icons.star;
  }
}
