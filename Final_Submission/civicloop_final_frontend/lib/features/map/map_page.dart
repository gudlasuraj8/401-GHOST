import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/quest_service.dart';
import '../../services/gps_service.dart';

// This is a schematic demo map, not a georeferenced street map.
(double, double) _schematicPoint(GpsPoint p) {
  if (p.latitude >= 0 &&
      p.latitude <= 1 &&
      p.longitude >= 0 &&
      p.longitude <= 1) return (p.latitude, p.longitude);
  return (
    0.1 + (p.longitude.abs() % 1) * 0.8,
    0.1 + (p.latitude.abs() % 1) * 0.8,
  );
}

// ============================================================
//  Neighbourhood Map & Hotspots
//  A self-contained, browser-native "map" drawn with a CustomPainter:
//  reported problems, a hotspot heatmap, places of interest, your
//  location, and a filter bar. No external map SDK, so it runs anywhere.
// ============================================================

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  ProblemCategory? _byCategory;
  Severity? _bySeverity;
  String? _byNeighbourhood;
  int _dayWindow = 30;
  bool _heat = true;
  bool _showPois = true;
  bool _showUser = true;
  bool _showSolved = true;
  CivicProblem? _selected;
  String _locLabel = 'Locating…';

  @override
  void initState() {
    super.initState();
    _resolveLocation();
  }

  Future<void> _resolveLocation() async {
    final result = await context.read<GpsService>().locate();
    if (!mounted) return;
    setState(() => _locLabel = result.live
        ? 'GPS: ${result.point.latitude.toStringAsFixed(4)}, ${result.point.longitude.toStringAsFixed(4)}'
        : 'Live GPS unavailable · schematic map');
  }

  List<CivicProblem> _visible() {
    final now = DateTime.now();
    final list = context.watch<AppState>().problems;
    return list.where((p) {
      if (_byCategory != null && p.category != _byCategory) return false;
      if (_bySeverity != null && p.severity != _bySeverity) return false;
      if (_byNeighbourhood != null && p.neighbourhood != _byNeighbourhood)
        return false;
      if (now.difference(p.reportedAt).inDays > _dayWindow) return false;
      if (!_showSolved && p.status == ProblemStatus.solved) return false;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible();
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(6),
          child: Text(
            'Schematic demo map · pins are illustrative, not geographic directions',
            style: TextStyle(fontSize: 11),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(_locLabel,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall),
        ),
        _filterBar(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) {
              final w = c.maxWidth.isFinite ? c.maxWidth : 600.0;
              final h = c.maxHeight.isFinite ? c.maxHeight : 400.0;
              return GestureDetector(
                onTapDown: (d) => _onTap(d.localPosition, w, h, visible),
                child: CustomPaint(
                  size: Size(w, h),
                  painter: _NeighbourhoodMapPainter(
                    problems: visible,
                    heat: _heat,
                    pois: _showPois ? Mock.pois : const [],
                    user: _showUser ? Mock.myLocation : null,
                    selected: _selected,
                    solvedVisible: _showSolved,
                  ),
                ),
              );
            },
          ),
        ),
        if (_selected != null) _detailDrawer(_selected!),
      ],
    );
  }

  void _onTap(Offset pos, double w, double h, List<CivicProblem> visible) {
    double best = 30.0; // max hit radius, in px
    CivicProblem? hit;
    for (final p in visible) {
      final (x, y) = _schematicPoint(p.position);
      final px = x * w - pos.dx;
      final py = y * h - pos.dy;
      final d = math.sqrt(px * px + py * py);
      if (d < best) {
        best = d;
        hit = p;
      }
    }
    setState(() => _selected = hit);
    if (hit != null)
      context.read<QuestService>().recordProgress('q6', token: hit.id);
  }

  // ---- filter bar ----
  Widget _filterBar() {
    final state = context.read<AppState>();
    final nhoods = {for (final p in state.problems) p.neighbourhood};
    return Container(
      padding: const EdgeInsets.all(10),
      color: Theme.of(context).colorScheme.surface,
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _drop(
            'Category',
            _byCategory?.short ?? 'All',
            ProblemCategory.values.map((c) => c.short).toList(),
            (v) => setState(
              () => _byCategory = v == null ? null : _categoryFor(v),
            ),
          ),
          _drop(
            'Severity',
            _bySeverity?.label ?? 'All',
            const ['All', 'Low', 'Medium', 'High', 'Critical'],
            (v) => setState(
              () => _bySeverity = v == null ? null : _severityFor(v),
            ),
          ),
          _drop(
            'Area',
            _byNeighbourhood ?? 'All',
            nhoods.toList(),
            (v) => setState(() => _byNeighbourhood = v),
          ),
          _drop(
            'Within',
            '${_dayWindow}d',
            const ['7d', '30d', '90d'],
            (v) => setState(() =>
                _dayWindow = v == null ? 90 : int.parse(v.replaceAll('d', ''))),
          ),
          _switch('Heat', _heat, (v) => setState(() => _heat = v)),
          _switch('POI', _showPois, (v) => setState(() => _showPois = v)),
          _switch('You', _showUser, (v) => setState(() => _showUser = v)),
        ],
      ),
    );
  }

  Widget _switch(String label, bool on, ValueChanged<bool> f) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Transform.scale(
              scale: 0.85,
              child: Switch(value: on, onChanged: f),
            ),
          ],
        ),
      );

  Widget _drop(
    String label,
    String current,
    List<String> options,
    ValueChanged<String?> onPick,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          final items = <String>['All', ...options.where((o) => o != 'All')];
          final chosen = items.firstWhere(
            (e) => (current == 'All' && e == 'All') || e == current,
            orElse: () => 'All',
          );
          showDialog(
            context: context,
            builder: (_) => _ListPickerDialog(
              title: label,
              options: items,
              value: chosen,
              onPick: onPick,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
              const SizedBox(width: 4),
              Text(
                current,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              const Icon(Icons.expand_more, size: 15, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  ProblemCategory _categoryFor(String s) {
    for (final c in ProblemCategory.values) {
      if (c.short == s || c.label == s) return c;
    }
    return ProblemCategory.roadsideLittering;
  }

  Severity _severityFor(String s) => switch (s) {
        'Low' => Severity.low,
        'Medium' => Severity.medium,
        'High' => Severity.high,
        _ => Severity.critical,
      };

  // ---- detail drawer (selected problem) ----
  Widget _detailDrawer(CivicProblem p) {
    return Container(
      width: double.maxFinite,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.severityColor(p.severity.order).withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              p.category.icon,
              color: AppTheme.severityColor(p.severity.order),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${p.category.label} · ${p.id}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  p.description,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _StatusPill(status: p.status),
                    const SizedBox(width: 8),
                    Text(
                      '${p.views} views · ${p.neighbourhood}',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => setState(() => _selected = null),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});
  final ProblemStatus status;
  @override
  Widget build(BuildContext context) {
    final c = AppTheme.statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(color: c, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _ListPickerDialog extends StatelessWidget {
  const _ListPickerDialog({
    required this.title,
    required this.options,
    required this.value,
    required this.onPick,
  });
  final String title;
  final List<String> options;
  final String value;
  final ValueChanged<String?> onPick;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: 240,
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final o in options)
              RadioListTile<String>(
                title: Text(o),
                value: o,
                groupValue: value,
                onChanged: (v) {
                  onPick(v == value ? null : v);
                  Navigator.of(context).pop();
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// The stylized neighbourhood canvas: a soft grid, POIs, a soft hotspot
/// heatmap, problem pins (per-category symbols, severity colouring,
/// open/solved), and the user marker.
class _NeighbourhoodMapPainter extends CustomPainter {
  _NeighbourhoodMapPainter({
    required this.problems,
    required this.heat,
    required this.pois,
    required this.user,
    required this.selected,
    required this.solvedVisible,
  });

  final List<CivicProblem> problems;
  final bool heat;
  final List<MapPoint> pois;
  final GpsPoint? user;
  final CivicProblem? selected;
  final bool solvedVisible;

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas, size);
    if (heat) _drawHeatmap(canvas, size);
    _drawPois(canvas, size);
    _drawPins(canvas, size);
    if (user != null) _drawUser(canvas, size);
  }

  (double, double) _xy(GpsPoint p, Size s) {
    final (x, y) = _schematicPoint(p);
    return (x * s.width, y * s.height);
  }

  void _drawGrid(Canvas c, Size s) {
    final paint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;
    const step = 40.0;
    for (var x = 0.0; x < s.width; x += step) {
      c.drawLine(Offset(x, 0), Offset(x, s.height), paint);
    }
    for (var y = 0.0; y < s.height; y += step) {
      c.drawLine(Offset(0, y), Offset(s.width, y), paint);
    }
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 6;
    c.drawLine(
      Offset(0, s.height * 0.42),
      Offset(s.width, s.height * 0.30),
      road,
    );
    c.drawLine(
      Offset(s.width * 0.25, 0),
      Offset(s.width * 0.38, s.height),
      road,
    );
  }

  void _drawHeatmap(Canvas c, Size s) {
    for (final p in problems) {
      if (p.status == ProblemStatus.solved) continue;
      final (x, y) = _xy(p.position, s);
      final radius = 18.0 + p.views * 0.5 + p.severity.order * 8;
      final col = AppTheme.severityColor(p.severity.order);
      final paint = Paint()
        ..color = col.withOpacity(0.20)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
      c.drawCircle(Offset(x, y), radius, paint);
    }
  }

  void _drawPois(Canvas c, Size s) {
    for (final p in pois) {
      final (x, y) = _xy(p.position, s);
      final col = switch (p.kind) {
        MapPointKind.waste => Colors.blueGrey,
        MapPointKind.recycling => AppTheme.accent,
        MapPointKind.event => Colors.amber,
        MapPointKind.user => AppTheme.primary,
      };
      final icon = switch (p.kind) {
        MapPointKind.waste => Icons.local_shipping,
        MapPointKind.recycling => Icons.recycling,
        MapPointKind.event => Icons.event,
        MapPointKind.user => Icons.person,
      };
      _drawBadge(c, Offset(x, y), icon, col, 20);
    }
  }

  void _drawPins(Canvas c, Size s) {
    for (final p in problems) {
      final (x, y) = _xy(p.position, s);
      final isSel = p.id == selected?.id;
      final col = AppTheme.severityColor(p.severity.order);
      final dim = p.status == ProblemStatus.solved && !solvedVisible;
      _drawPin(
        c,
        Offset(x, y),
        p.category.icon,
        col,
        scale: isSel ? 1.25 : 1.0,
        opacity: dim ? 0.35 : 1.0,
      );
    }
  }

  void _drawUser(Canvas c, Size s) {
    final (x, y) = _xy(user!, s);
    final ripple = Paint()
      ..color = AppTheme.primary.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    c.drawCircle(Offset(x, y), 26, ripple);
    _drawBadge(c, Offset(x, y), Icons.my_location, AppTheme.primary, 22);
  }

  void _drawPin(
    Canvas c,
    Offset center,
    IconData icon,
    Color col, {
    required double scale,
    double opacity = 1.0,
  }) {
    final r = 13.0 * scale;
    final halo = Paint()
      ..color = Colors.white
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4);
    c.drawCircle(center, r + 3, halo);
    c.drawCircle(center, r, Paint()..color = col.withOpacity(opacity));
    c.drawCircle(
      center,
      r,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    _drawGlyph(c, center, icon, Colors.white.withOpacity(opacity), r);
  }

  void _drawBadge(Canvas c, Offset center, IconData icon, Color col, double r) {
    c.drawCircle(center, r, Paint()..color = col);
    _drawGlyph(c, center, icon, Colors.white, r * 0.9);
  }

  /// Paints a Material icon glyph at [center]. Uses the code point so both
  /// BMP and astral-plane icons render as a valid ligature.
  void _drawGlyph(
    Canvas c,
    Offset center,
    IconData icon,
    Color col,
    double size,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          color: col,
          fontSize: size,
          fontFamily: 'Material Icons',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(c, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _NeighbourhoodMapPainter old) =>
      old.problems != problems ||
      old.heat != heat ||
      old.pois != pois ||
      old.selected != selected ||
      old.user != user ||
      old.solvedVisible != solvedVisible;
}
