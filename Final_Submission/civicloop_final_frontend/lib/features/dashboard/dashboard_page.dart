import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/images.dart';
import '../../shared/widgets.dart';

/// The user dashboard includes:
/// identity, points, rank, badges, nearby + major problems, AI-recommended
/// actions, quick report / waste-scan / waste-transformation buttons, map
/// access, upcoming campaigns, contribution history, pending & solved, rewards,
/// and environmental impact.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final u = state.user;
    final near = state.nearby(u.neighbourhood);
    final major = state.major(u.neighbourhood);
    final aiAction = _recommend(state);
    final compact = MediaQuery.sizeOf(context).width < 600;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            _GreetingHeader(u: u, points: u.points, rank: u.rank),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _ImageQuickAction(
                    image: AppImages.questImage('quest-cleanup'),
                    icon: Icons.emoji_events,
                    label: 'Daily quests · Level ${state.xp ~/ 100 + 1}',
                    color: AppTheme.accent,
                    onTap: () => Navigator.of(context).pushNamed('/quests'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ImageQuickAction(
                    image: AppImages.photo('environmental-impact'),
                    icon: Icons.eco,
                    label: 'Environmental impact',
                    color: AppTheme.primary,
                    onTap: () => Navigator.of(context).pushNamed('/impact'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Rewards + Impact row
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Available rewards',
                    value: '${state.rewards.length}',
                    icon: Icons.card_giftcard,
                    color: AppTheme.accent,
                    subtitle: 'Illustrative local rewards',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: _ImpactMini(state: state)),
              ],
            ),
            const SizedBox(height: 16),

            // Quick actions - now with real images and navigation
            SectionHeader(title: 'Quick actions'),
            Row(
              children: [
                Expanded(
                  child: _ImageQuickAction(
                    image: 'https://picsum.photos/seed/report-action/320/200',
                    icon: Icons.add_a_photo,
                    label: 'Report Problem',
                    color: AppTheme.primary,
                    onTap: () => Navigator.of(context).pushNamed('/report/new'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ImageQuickAction(
                    image: 'https://picsum.photos/seed/scan-waste/320/200',
                    icon: Icons.qr_code_scanner,
                    label: 'Scan Waste',
                    color: Colors.indigo,
                    onTap: () => Navigator.of(context).pushNamed('/waste/scan'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ImageQuickAction(
                    image: 'https://picsum.photos/seed/transform-waste/320/200',
                    icon: Icons.transform,
                    label: 'Transform',
                    color: AppTheme.accent,
                    onTap: () =>
                        Navigator.of(context).pushNamed('/waste/transform'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Map access
            _ImageQuickAction(
              image: 'https://picsum.photos/seed/neighbourhood-map/640/200',
              icon: Icons.map,
              label: 'Open Neighbourhood Map',
              color: Colors.blueGrey,
              onTap: () => Navigator.of(context).pushNamed('/map'),
              wide: true,
            ),
            const SizedBox(height: 16),

            // Nearby problems with images
            SectionHeader(
              title: 'Nearby problems',
              action: '${near.length} found',
            ),
            if (near.isEmpty)
              _EmptyHint('No nearby problems in ${u.neighbourhood}.')
            else
              ...near.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ImageProblemRow(
                    problem: p,
                    onTap: () => Navigator.of(
                      context,
                    ).pushNamed('/report/detail', arguments: p.id),
                  ),
                ),
              ),

            // Major problems
            if (major.isNotEmpty) ...[
              SectionHeader(title: 'Major problems here'),
              ...major.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ImageProblemRow(
                    problem: p,
                    onTap: () => Navigator.of(
                      context,
                    ).pushNamed('/report/detail', arguments: p.id),
                  ),
                ),
              ),
            ],

            // AI recommendation
            SectionHeader(
              title: 'Recommended for you',
              action: 'Based on open reports',
            ),
            _AiRecommendCard(action: aiAction),
            const SizedBox(height: 12),

            // Upcoming campaigns with images
            SectionHeader(title: 'Upcoming campaigns'),
            ...state.events
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _ImageEventCard(event: e),
                  ),
                )
                .toList(),

            // Contribution history
            SectionHeader(title: 'Your contributions'),
            ...state.contributions
                .take(4)
                .map(
                  (c) => Card(
                    child: ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        backgroundColor: AppTheme.accent.withOpacity(0.12),
                        child: const Icon(
                          Icons.check,
                          color: AppTheme.accent,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        '${c.problemId} · ${c.title}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      subtitle: Text(
                        '${c.statusLabel} · ${c.when.toLocal().toIso8601String().split('T').first}',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),

            // Previously reported
            SectionHeader(
              title: 'Previously reported',
              action:
                  '${state.mineCount} by you · ${state.pendingCount} open · ${state.solvedCount} solved',
            ),
            const SizedBox(height: 12),

            // Rewards with images
            SectionHeader(title: 'Rewards you can redeem'),
            SizedBox(
              height: 170,
              child: compact
                  ? ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.rewards.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (_, index) => SizedBox(
                          width: 180,
                          child: _RewardCard(reward: state.rewards[index])),
                    )
                  : Row(
                      children: state.rewards
                          .map((r) => Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  child: _RewardCard(reward: r),
                                ),
                              ))
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _kindIcon(String k) => switch (k) {
        'cleanup' => Icons.cleaning_services,
        'workshop' => Icons.workspace_premium,
        'drive' => Icons.park,
        _ => Icons.campaign,
      };

  String _recommend(AppState s) {
    final open =
        s.problems.where((p) => p.status != ProblemStatus.solved).toList();
    if (open.isEmpty) {
      return 'Keep the momentum - review solved reports and add follow-up photos.';
    }
    int score(ProblemCategory c) => open.where((p) => p.category == c).length;
    var best = open.first.category;
    for (final p in open) {
      if (score(p.category) > score(best)) best = p.category;
    }
    return 'Most open reports near you are "${best.label.toLowerCase()}". A quick ${best.short} report keeps your streak going.';
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')} ${d.year} · ${d.hour}:${(d.minute).toString().padLeft(2, '0')}';
}

// ---- enhanced local widgets with images ----

class _GreetingHeader extends StatelessWidget {
  const _GreetingHeader({
    required this.u,
    required this.points,
    required this.rank,
  });
  final UserProfile u;
  final int points;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.white24,
              child: Text(
                u.initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi, ${u.name.split(' ').first}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.place, size: 13, color: Colors.white70),
                      const SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          '${u.neighbourhood}, ${u.city}',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  '$points',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'pts · #${rank}',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ImpactMini extends StatelessWidget {
  const _ImpactMini({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ImpactStats>(
      future: context.read<ImpactService>().getStats(),
      builder: (context, snapshot) {
        final progress = snapshot.data?.ringProgress ?? 0.0;
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.of(context).pushNamed('/impact'),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 54,
                    height: 54,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: progress,
                          color: AppTheme.accent,
                          backgroundColor: Colors.grey.shade200,
                          strokeWidth: 5,
                        ),
                        Text(
                          '${(progress * 100).round()}%',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Impact score',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'Activity estimate · view details',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ImageProblemRow extends StatelessWidget {
  const _ImageProblemRow({required this.problem, required this.onTap});
  final CivicProblem problem;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            // Category image
            SizedBox(
              width: 80,
              height: 80,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (problem.photoBytes != null)
                    Image.memory(problem.photoBytes!, fit: BoxFit.cover)
                  else
                    Image.network(
                      AppImages.photoFor(problem.category),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: BoxDecoration(
                          gradient: AppImages.gradFor(problem.category),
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
                  Center(
                    child: AppImages.iconFor(
                      problem.category,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.severityColor(
                              problem.severity.order,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            problem.severity.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.statusColor(problem.status),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            problem.status.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      problem.category.label,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      problem.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 12,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                            child: Text(
                          '${problem.neighbourhood} · ${problem.views} views',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 11,
                          ),
                        )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AiRecommendCard extends StatelessWidget {
  const _AiRecommendCard({required this.action});
  final String action;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.accent.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_awesome, color: AppTheme.accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Next: report this type',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    action,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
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

class _ImageQuickAction extends StatelessWidget {
  const _ImageQuickAction({
    required this.image,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.wide = false,
  });
  final String image;
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final child = Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          image,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [color, AppTheme.primaryDark]),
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
                Colors.black.withOpacity(0.6),
              ],
            ),
          ),
        ),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );

    return Material(
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: wide
            ? SizedBox(height: 100, child: child)
            : SizedBox(height: 132, child: child),
      ),
    );
  }
}

class _ImageEventCard extends StatelessWidget {
  const _ImageEventCard({required this.event});
  final CommunityEvent event;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          final quests = context.read<QuestService>();
          final impact = context.read<ImpactService>();
          final db = context.read<DatabaseService>();
          final appState = context.read<AppState>();
          final joined = await db.getBool('event_joined_${event.id}') ?? false;
          if (!context.mounted) return;
          if (joined) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('You already RSVP’d to this event.'),
              ),
            );
            return;
          }
          final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(event.title),
              content: const Text(
                'Save an RSVP on this device? This is a demo RSVP, not a confirmed booking with an organiser.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('RSVP'),
                ),
              ],
            ),
          );
          if (confirm != true) return;
          await db.setBool('event_joined_${event.id}', true);
          await quests.recordProgress('q3', token: event.id);
          await impact.recordEvent();
          await appState.awardPoints(10);
          if (context.mounted)
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('RSVP saved locally.')),
            );
        },
        child: SizedBox(
          height: 190,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                AppImages.photoForEvent(event),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppTheme.primary.withOpacity(0.1),
                  child: Center(
                    child: Icon(
                      _kindIcon(event.kind),
                      size: 48,
                      color: AppTheme.primary,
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
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            _kindIcon(event.kind),
                            color: AppTheme.primary,
                            size: 20,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _fmt(event.date),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Tap to RSVP',
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _kindIcon(String k) => switch (k) {
        'cleanup' => Icons.cleaning_services,
        'workshop' => Icons.workspace_premium,
        'drive' => Icons.park,
        _ => Icons.campaign,
      };

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')} ${d.year} · ${d.hour}:${(d.minute).toString().padLeft(2, '0')}';
}

class _RewardCard extends StatelessWidget {
  const _RewardCard({required this.reward});
  final Reward reward;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            AppImages.photoForReward(reward.title),
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: double.maxFinite,
            errorBuilder: (_, __, ___) =>
                Container(color: AppTheme.primaryDark),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.1),
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    Icon(
                      reward.earned ? Icons.check_circle : Icons.store,
                      color: Colors.white,
                      size: 20,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${reward.pointsCost} pts',
                        style: const TextStyle(
                          color: AppTheme.accent,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  reward.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  reward.description,
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint(this.msg);
  final String msg;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Text(
          msg,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
        ),
      );
}
