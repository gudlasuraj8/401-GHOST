import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/images.dart';
import '../../shared/widgets.dart';

/// Environmental Impact. Shows the impact ring, stats tiles,
/// and a breakdown of the user's contributions.
class ImpactPage extends StatefulWidget {
  const ImpactPage({super.key});

  @override
  State<ImpactPage> createState() => _ImpactPageState();
}

class _ImpactPageState extends State<ImpactPage>
    with SingleTickerProviderStateMixin {
  ImpactStats? _stats;
  late AnimationController _anim;
  late Animation<double> _ringAnim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _ringAnim = CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic);
    _load();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final impactService = context.read<ImpactService>();
    final stats = await impactService.getStats();
    if (!mounted) return;
    setState(() => _stats = stats);
    _anim.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Environmental impact')),
      body: _stats == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
              children: [
                // Impact Ring - large and prominent
                Center(
                  child: AnimatedBuilder(
                    animation: _ringAnim,
                    builder: (_, __) => SizedBox.square(
                      dimension: 220,
                      child: CustomPaint(
                        size: const Size(220, 220),
                        painter: _ImpactRingPainter(
                          progress: _stats!.ringProgress * _ringAnim.value,
                          color: AppTheme.accent,
                          bgColor: Colors.grey.shade200,
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${(_stats!.ringProgress * 100).round()}%',
                                style: const TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primary,
                                ),
                              ),
                              const Text(
                                'Impact Score',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Stat tiles row
                Row(
                  children: [
                    Expanded(
                      child: _ImpactStat(
                        'Reports',
                        _stats!.reports.toString(),
                        Icons.report,
                        AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ImpactStat(
                        'Waste Scans',
                        _stats!.wasteScans.toString(),
                        Icons.qr_code_scanner,
                        Colors.orange.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _ImpactStat(
                        'Events',
                        _stats!.eventsJoined.toString(),
                        Icons.event,
                        Colors.blue.shade700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ImpactStat(
                        'Marked solved',
                        _stats!.reportsVerified.toString(),
                        Icons.verified,
                        AppTheme.accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Environmental metrics
                SectionHeader(title: 'Estimated environmental impact'),
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Illustrative estimates from local activity counters, not measured emissions or verified recycling outcomes.',
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _MetricTile(
                                'Est. CO₂',
                                '${_stats!.co2SavedKg} kg',
                                Icons.cloud_off,
                                Colors.blue,
                              ),
                            ),
                            Expanded(
                              child: _MetricTile(
                                'Est. waste',
                                '${_stats!.wasteDivertedKg} kg',
                                Icons.recycling,
                                Colors.orange,
                              ),
                            ),
                            Expanded(
                              child: _MetricTile(
                                'Trees Equiv.',
                                '${_stats!.treesEquivalent} 🌳',
                                Icons.forest,
                                AppTheme.accent,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Breakdown
                SectionHeader(title: 'Your Contributions'),
                Card(
                  child: Column(
                    children: [
                      _ContributionRow(
                        'Civic reports filed',
                        _stats!.reports,
                        Icons.report,
                        AppTheme.primary,
                      ),
                      _ContributionRow(
                        'Waste items scanned',
                        _stats!.wasteScans,
                        Icons.qr_code_scanner,
                        Colors.orange.shade700,
                      ),
                      _ContributionRow(
                        'Events joined',
                        _stats!.eventsJoined,
                        Icons.event,
                        Colors.blue.shade700,
                      ),
                      _ContributionRow(
                        'Reports verified',
                        _stats!.reportsVerified,
                        Icons.verified,
                        AppTheme.accent,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Call to action
                Card(
                  color: AppTheme.primary.withOpacity(0.08),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.trending_up,
                              color: AppTheme.primary,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Grow your impact',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppTheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Every report, scan, and event makes your neighbourhood cleaner '
                          'and greener. Complete daily quests to earn bonus XP and climb '
                          'the leaderboard!',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _ImpactStat extends StatelessWidget {
  const _ImpactStat(this.label, this.value, this.icon, this.color);
  final String label, value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: color.withOpacity(0.7)),
            ),
          ],
        ),
      );
}

class _MetricTile extends StatelessWidget {
  const _MetricTile(this.label, this.value, this.icon, this.color);
  final String label, value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
}

class _ContributionRow extends StatelessWidget {
  const _ContributionRow(this.label, this.count, this.icon, this.color);
  final String label;
  final int count;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      );
}

class _ImpactRingPainter extends CustomPainter {
  _ImpactRingPainter({
    required this.progress,
    required this.color,
    required this.bgColor,
  });

  final double progress;
  final Color color;
  final Color bgColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    final strokeWidth = 16.0;

    // Background ring
    final bgPaint = Paint()
      ..color = bgColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);

    // Progress ring
    final progressPaint = Paint()
      ..shader = LinearGradient(
        colors: [color, color.withOpacity(0.6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * 3.14159 * progress.clamp(0.0, 1.0).toDouble();
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2, // start at top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ImpactRingPainter old) =>
      old.progress != progress || old.color != color || old.bgColor != bgColor;
}
