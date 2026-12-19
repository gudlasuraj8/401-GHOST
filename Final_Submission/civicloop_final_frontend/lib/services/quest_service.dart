import 'package:flutter/material.dart';

import 'dart:async';
import '../core/models/models.dart';
import 'service_base.dart';
import 'database_service.dart';

/// Daily quests, streaks, and goal challenges. The real path fetches quests
/// from a server; offline it generates deterministic daily quests from a
/// fixed pool so every day looks fresh but repeatable.
class QuestService {
  QuestService({ServiceConfig? config, DatabaseService? db})
      : config = config ?? defaultConfig,
        db = db ?? DatabaseService.instance;
  final ServiceConfig config;
  final DatabaseService db;

  static const _streakKey = 'streak_days';
  static const _lastDateKey = 'streak_last_date';
  static Future<void> _queue = Future<void>.value();

  String get _day => DateTime.now().toIso8601String().split('T').first;
  String _key(String id, String day) => 'quest_${day}_$id';
  String _doneKey(String day) => 'quest_claimed_$day';

  Future<T> _serial<T>(Future<T> Function() work) {
    final result = _queue.then((_) => work());
    _queue = result.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    return result;
  }

  List<Quest> _todaysPool(String day) {
    final shuffled = List<Quest>.from(_questPool());
    SeededRandom(hashSeed(day)).shuffle(shuffled);
    return shuffled.take(3).toList();
  }

  Future<List<Quest>> getTodaysQuests() async {
    final day = _day;
    final quests = _todaysPool(day);
    final result = <Quest>[];
    for (final q in quests) {
      final done = await db.getInt(_key(q.id, day)) ?? 0;
      result.add(
        Quest(
          id: q.id,
          title: q.title,
          description: q.description,
          image: q.image,
          icon: q.icon,
          rewards: q.rewards,
          target: q.target,
          done: done.clamp(0, q.target).toInt(),
          urgent: q.urgent,
          category: q.category,
        ),
      );
    }
    return result;
  }

  /// Counts a real app activity; optional token prevents the same item counting twice.
  Future<bool> recordProgress(
    String questId, {
    int amount = 1,
    String? token,
  }) =>
      _serial(() async {
        if (amount <= 0) return false;
        final key = _key(questId, _day);
        if (token != null) {
          final tokens = List<String>.of(
            await db.getStringList('${key}_tokens') ?? [],
          );
          if (tokens.contains(token)) return false;
          tokens.add(token);
          await db.setStringList('${key}_tokens', tokens);
        }
        await db.setInt(key, (await db.getInt(key) ?? 0) + amount);
        return true;
      });

  Future<int> getStreak() async {
    final last = await db.getString(_lastDateKey);
    if (last == null) return 0;
    final diff = DateTime.parse(_day).difference(DateTime.parse(last)).inDays;
    return diff <= 1 ? await db.getInt(_streakKey) ?? 0 : 0;
  }

  Future<void> recordActivity() async {
    final today = _day;
    final last = await db.getString(_lastDateKey);
    if (last == today) return;
    final previous = last == null ? null : DateTime.tryParse(last);
    final days = previous == null
        ? 0
        : DateTime.parse(today).difference(previous).inDays;
    final streak = days == 1 ? (await db.getInt(_streakKey) ?? 0) + 1 : 1;
    await db.setString(_lastDateKey, today);
    await db.setInt(_streakKey, streak);
  }

  Future<bool> isQuestDone(String questId) async =>
      (await db.getStringList(_doneKey(_day)) ?? []).contains(questId);

  /// Only claim a today's quest when the target is met, once per calendar day.
  Future<QuestRewards?> completeQuest(String questId) => _serial(() async {
        final day = _day;
        final matches = _todaysPool(day).where((q) => q.id == questId);
        if (matches.isEmpty) return null;
        final q = matches.first;
        final done = await db.getInt(_key(q.id, day)) ?? 0;
        final claimed = List<String>.of(
          await db.getStringList(_doneKey(day)) ?? [],
        );
        if (done < q.target || claimed.contains(q.id)) return null;
        claimed.add(q.id);
        await db.setStringList(_doneKey(day), claimed);
        await recordActivity();
        if (q.id != 'q8') await db.setInt(_key('q8', day), 1);
        return q.rewards;
      });

  // ---- offline quest pool ----
  static List<Quest> _questPool() => [
        Quest(
          id: 'q1',
          title: 'Report a problem',
          description: 'Submit any civic issue with a photo and location.',
          image: 'https://picsum.photos/seed/quest-report/480/480',
          icon: Icons.report,
          rewards: QuestRewards(xp: 50, points: 20),
          target: 1,
          done: 0,
        ),
        Quest(
          id: 'q2',
          title: 'Scan waste',
          description: 'Use the waste scanner on something you throw away.',
          image: 'https://picsum.photos/seed/quest-scan/480/480',
          icon: Icons.qr_code_scanner,
          rewards: QuestRewards(xp: 40, points: 15),
          target: 1,
          done: 0,
        ),
        Quest(
          id: 'q3',
          title: 'Join an event',
          description: 'RSVP to a campaign from the dashboard.',
          image: 'https://picsum.photos/seed/quest-event/480/480',
          icon: Icons.event,
          rewards: QuestRewards(xp: 60, points: 25),
          target: 1,
          done: 0,
        ),
        Quest(
          id: 'q4',
          title: 'Verify a report',
          description: 'Open a complaint and mark it solved.',
          image: 'https://picsum.photos/seed/quest-verify/480/480',
          icon: Icons.verified,
          rewards: QuestRewards(xp: 35, points: 15),
          target: 1,
          done: 0,
        ),
        Quest(
          id: 'q5',
          title: 'Share the app',
          description:
              'Copy an invitation from Settings to share with a neighbour.',
          image: 'https://picsum.photos/seed/quest-share/480/480',
          icon: Icons.share,
          rewards: QuestRewards(xp: 25, points: 10),
          target: 1,
          done: 0,
        ),
        Quest(
          id: 'q6',
          title: 'Explore the map',
          description:
              'View 5 different problem pins on the neighbourhood map.',
          image: 'https://picsum.photos/seed/quest-map/480/480',
          icon: Icons.map,
          rewards: QuestRewards(xp: 30, points: 10),
          target: 5,
          done: 0,
        ),
        Quest(
          id: 'q7',
          title: 'Earn 100 points today',
          description: 'Any combination of reports, scans, and verifications.',
          image: 'https://picsum.photos/seed/quest-points/480/480',
          icon: Icons.workspace_premium,
          rewards: QuestRewards(xp: 80, points: 0),
          target: 100,
          done: 0,
        ),
        Quest(
          id: 'q8',
          title: 'Streak saver',
          description: 'Claim another daily quest to keep your streak alive.',
          image: 'https://picsum.photos/seed/quest-streak/480/480',
          icon: Icons.local_fire_department,
          urgent: true,
          rewards: QuestRewards(xp: 20, points: 10),
          target: 1,
          done: 0,
        ),
      ];

  static Quest _fromJson(Map<String, dynamic> m) => Quest(
        id: m['id'] as String? ?? '',
        title: m['title'] as String? ?? '',
        description: m['description'] as String? ?? '',
        image: m['image'] as String? ?? '',
        icon: _iconFrom('${m['icon'] ?? 'task'}'),
        rewards: QuestRewards(
          xp: m['xp'] as int? ?? 0,
          points: m['points'] as int? ?? 0,
        ),
        target: m['target'] as int? ?? 1,
        done: m['done'] as int? ?? 0,
        urgent: m['urgent'] as bool? ?? false,
        category: _kindFrom('${m['kind'] ?? 'daily'}'),
      );

  static IconData _iconFrom(String s) {
    if (s.contains('report')) return Icons.report;
    if (s.contains('scan') || s.contains('qr')) return Icons.qr_code_scanner;
    if (s.contains('event')) return Icons.event;
    if (s.contains('verify')) return Icons.verified;
    if (s.contains('share')) return Icons.share;
    if (s.contains('map')) return Icons.map;
    if (s.contains('point') || s.contains('workspace'))
      return Icons.workspace_premium;
    if (s.contains('fire') || s.contains('streak'))
      return Icons.local_fire_department;
    return Icons.task;
  }

  static QuestKind _kindFrom(String s) {
    if (s.contains('goal')) return QuestKind.goal;
    if (s.contains('challenge')) return QuestKind.challenge;
    return QuestKind.daily;
  }
}
