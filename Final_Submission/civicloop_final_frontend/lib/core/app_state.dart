import 'package:flutter/material.dart';

import 'mock_data.dart';
import 'models/models.dart';
import '../services/database_service.dart';
import '../services/quest_service.dart';

/// Single in-memory source of truth so the four feature modules never need
/// their own state management. Both developers build screens that read and
/// write through here; when a backend arrives, this becomes the repository.
class AppState extends ChangeNotifier {
  AppState(
      {UserProfile? initialUser,
      int? initialPoints,
      int initialXp = 0,
      DatabaseService? database})
      : database = database ?? DatabaseService.instance,
        xp = initialXp,
        user = initialPoints == null
            ? (initialUser ?? Mock.user)
            : _copyUserWithPoints(initialUser ?? Mock.user, initialPoints),
        _problems = List.of(Mock.problems),
        _events = List.of(Mock.events),
        _contributions = List.of(Mock.contributions);

  final DatabaseService database;
  UserProfile user;
  int xp;
  List<CivicProblem> _problems;
  List<CommunityEvent> _events;
  List<Contribution> _contributions;

  // ---- read-only views ----
  List<CivicProblem> get problems => List.unmodifiable(_problems);
  List<CommunityEvent> get events => List.unmodifiable(_events);
  List<Contribution> get contributions => List.unmodifiable(_contributions);
  List<Reward> get rewards => Mock.rewards;
  List<LeaderRow> get leaderboard {
    final rows = Mock.leaderboard
        .where((r) => r.name != Mock.user.name && r.name != user.name)
        .toList()
      ..add(
        LeaderRow(user.rank, user.name, user.neighbourhood, user.points),
      );
    rows.sort((a, b) => b.points.compareTo(a.points));
    return [
      for (var i = 0; i < rows.length; i++)
        LeaderRow(i + 1, rows[i].name, rows[i].neighbourhood, rows[i].points),
    ];
  }

  List<MapPoint> get pois => Mock.pois;

  int get pendingCount =>
      _problems.where((p) => p.status != ProblemStatus.solved).length;
  int get solvedCount =>
      _problems.where((p) => p.status == ProblemStatus.solved).length;
  int get mineCount => _problems.where((p) => p.mine).length;

  List<CivicProblem> nearby(String neighbourhood) =>
      _problems.where((p) => p.neighbourhood == neighbourhood).toList();
  List<CivicProblem> major(String neighbourhood) => _problems
      .where((p) => p.neighbourhood == neighbourhood && p.isHighPriority)
      .toList();

  // ---- mutations (fire-and-forget; would become API calls) ----
  void setUser(UserProfile u) {
    user = u;
    notifyListeners();
  }

  void addProblem(CivicProblem p) {
    _problems.insert(0, p);
    _contributions.insert(
      0,
      Contribution(
        p.id,
        p.category.short,
        'Reported by you',
        'Open',
        DateTime.now(),
      ),
    );
    _notify();
  }

  void toggleSolved(String id) {
    final i = _problems.indexWhere((p) => p.id == id);
    if (i < 0) return;
    final p = _problems[i];
    final newStatus = p.status == ProblemStatus.solved
        ? ProblemStatus.open
        : ProblemStatus.solved;
    _problems[i] = CivicProblem(
      id: p.id,
      category: p.category,
      severity: p.severity,
      status: newStatus,
      description: p.description,
      position: p.position,
      reportedAt: p.reportedAt,
      neighbourhood: p.neighbourhood,
      reporterName: p.reporterName,
      views: p.views,
      aiLabel: p.aiLabel,
      photoHint: p.photoHint,
      photoBytes: p.photoBytes,
      mine: p.mine,
    );
    _notify();
  }

  void addEvent(CommunityEvent e) {
    _events.add(e);
    _notify();
  }

  /// Game loop: award points (and optionally a badge) for a completed quest,
  /// scan, or report. Updates the in-memory user so the dashboard, XP bar, and
  /// leaderboard reflect the gain immediately.
  Future<void> awardPoints(
    int amount, {
    int xpEarned = 0,
  }) async {
    if (amount < 0 || xpEarned < 0) return;
    xp += xpEarned;
    user = _copyUserWithPoints(user, user.points + amount);
    _notify();
    await database.setJson('civic_progress', {
      'points': user.points,
      'xp': xp,
    });
    if (amount > 0)
      await QuestService(db: database).recordProgress('q7', amount: amount);
  }

  void resetProgress() {
    user = _copyUserWithPoints(
        user, user.email == Mock.user.email ? Mock.user.points : 0);
    xp = 0;
    _problems = List.of(Mock.problems);
    _events = List.of(Mock.events);
    _contributions = List.of(Mock.contributions);
    _notify();
  }

  static UserProfile _copyUserWithPoints(UserProfile u, int points) =>
      UserProfile(
        name: u.name,
        email: u.email,
        category: u.category,
        city: u.city,
        neighbourhood: u.neighbourhood,
        points: points,
        rank: 1 +
            Mock.leaderboard
                .where(
                  (r) =>
                      r.name != Mock.user.name &&
                      r.name != u.name &&
                      r.points > points,
                )
                .length,
        badges: u.badges,
        bio: u.bio,
      );

  void _notify() => notifyListeners();
}
