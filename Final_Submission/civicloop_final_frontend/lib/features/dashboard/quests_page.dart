import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/images.dart';
import '../../shared/widgets.dart';

/// Daily Quests & Streaks. Shows three daily quests,
/// the user's streak, and lets them complete quests for XP/points.
class QuestsPage extends StatefulWidget {
  const QuestsPage({super.key});

  @override
  State<QuestsPage> createState() => _QuestsPageState();
}

class _QuestsPageState extends State<QuestsPage> {
  List<Quest> _quests = [];
  int _streak = 0;
  bool _loading = true;
  bool _claiming = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final service = context.read<QuestService>();
    final qs = await service.getTodaysQuests();
    final streak = await service.getStreak();
    if (!mounted) return;
    setState(() {
      _quests = qs;
      _streak = streak;
      _loading = false;
    });
  }

  Future<void> _complete(Quest q) async {
    if (_claiming) return;
    final questService = context.read<QuestService>();
    final sound = context.read<SoundService>();
    final state = context.read<AppState>();
    setState(() => _claiming = true);
    try {
      final rewards = await questService.completeQuest(q.id);
      if (rewards == null) {
        if (mounted)
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Finish the task first, or it has already been claimed.',
              ),
            ),
          );
        return;
      }
      await state.awardPoints(
        rewards.points,
        xpEarned: rewards.xp,
      );
      await sound.questComplete();
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Quest complete! +${rewards.xp} XP +${rewards.points} pts',
            ),
          ),
        );
      if (mounted) await _load();
    } finally {
      if (mounted) setState(() => _claiming = false);
    }
  }

  Future<void> _openTask(Quest q) async {
    final route = switch (q.id) {
      'q1' => '/report/new',
      'q2' => '/waste/scan',
      'q3' => '/dashboard',
      'q4' => '/report',
      'q5' => '/settings',
      'q6' => '/map',
      'q7' => '/dashboard',
      _ => null,
    };
    if (route != null) {
      await Navigator.of(context).pushNamed(route);
      if (mounted) await _load();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Claim another quest first.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quests'),
        actions: [
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh quests',
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.accent],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        color: Colors.white,
                        size: 48,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$_streak day streak',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Finish real activities and claim each quest once today.',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _XpBar(user: state.user, xp: state.xp),
                const SizedBox(height: 20),
                const SectionHeader(title: "Today's Quests"),
                ..._quests.map(
                  (q) => _QuestCard(
                    key: ValueKey('${q.id}-${q.done}-${state.xp}'),
                    quest: q,
                    onComplete: _complete,
                    onOpenTask: _openTask,
                    claiming: _claiming,
                  ),
                ),
              ],
            ),
    );
  }
}

class _XpBar extends StatelessWidget {
  const _XpBar({required this.user, required this.xp});
  final int xp;
  final UserProfile user;

  @override
  Widget build(BuildContext context) {
    final level = xp ~/ 100 + 1;
    final xpForNext = level * 100;
    final progress = (xp % 100) / 100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Level $level',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              '$xp / $xpForNext XP',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 10,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            FractionallySizedBox(
              widthFactor: progress.clamp(0.0, 1.0).toDouble(),
              child: Container(
                height: 10,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primary, AppTheme.accent],
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuestCard extends StatefulWidget {
  const _QuestCard({
    super.key,
    required this.quest,
    required this.onComplete,
    required this.onOpenTask,
    required this.claiming,
  });
  final bool claiming;
  final Future<void> Function(Quest) onOpenTask;
  final Quest quest;
  final Future<void> Function(Quest) onComplete;

  @override
  State<_QuestCard> createState() => _QuestCardState();
}

class _QuestCardState extends State<_QuestCard> {
  bool _done = false;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _checkDone();
  }

  Future<void> _checkDone() async {
    final questService = context.read<QuestService>();
    final done = await questService.isQuestDone(widget.quest.id);
    if (mounted)
      setState(() {
        _done = done;
        _checking = false;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: _checking || _done || widget.claiming
            ? null
            : () async {
                if (widget.quest.isComplete) {
                  await widget.onComplete(widget.quest);
                  if (mounted) await _checkDone();
                } else {
                  await widget.onOpenTask(widget.quest);
                }
              },
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            // Background image with gradient overlay
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      widget.quest.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.primary, AppTheme.accent],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.5),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Foreground content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          widget.quest.icon,
                          color: AppTheme.primary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.quest.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (widget.quest.urgent)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'URGENT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (_done)
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.accent.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 22,
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _checking
                                ? 'Loading'
                                : widget.quest.isComplete
                                    ? 'Claim'
                                    : 'Start',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.quest.description,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  // Progress bar
                  Row(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: widget.quest.progress,
                              child: Container(
                                height: 6,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${(widget.quest.progress * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Rewards
                  Wrap(
                    spacing: 10,
                    children: [
                      if (widget.quest.rewards.xp > 0)
                        _RewardChip(
                          Icons.star,
                          '+${widget.quest.rewards.xp} XP',
                        ),
                      if (widget.quest.rewards.points > 0)
                        _RewardChip(
                          Icons.workspace_premium,
                          '+${widget.quest.rewards.points} pts',
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RewardChip extends StatelessWidget {
  const _RewardChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ],
        ),
      );
}
