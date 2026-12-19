import 'dart:convert' as civic_encoding;
import '../../services/civic_api.dart' as civic_backend;
import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/images.dart';
import '../../shared/widgets.dart';

// ============================================================
//  Civic Problem Reporting
//  One file, three widgets: landing, the new-report wizard, and
//  the complaint detail / tracker. Owned by one developer.
// ============================================================

/// Landing for the "Report" tab: quick category shortcuts + my complaints.
class ReportLanding extends StatelessWidget {
  const ReportLanding({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final mine = state.problems.where((p) => p.mine).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
      children: [
        SectionHeader(title: 'Report a problem'),
        const Text(
          'Pick a category to start, or add your own.',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 10),
        // Categories as image cards
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: ProblemCategory.values
              .map(
                (c) => _CategoryCard(
                  category: c,
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed('/report/new', arguments: c),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          icon: const Icon(Icons.add_a_photo),
          label: const Text('Report with a photo'),
          onPressed: () => Navigator.of(context).pushNamed('/report/new'),
        ),
        const SizedBox(height: 8),
        SectionHeader(
          title: 'My complaints',
          action:
              '${mine.length} tracked · ${state.pendingCount} pending · ${state.solvedCount} resolved',
        ),
        if (mine.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'No reports yet - be the first in your lane.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          )
        else
          ...mine.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _ImageProblemRow(
                problem: p,
                onTap: () => Navigator.of(
                  context,
                ).pushNamed('/report/detail', arguments: p.id),
              ),
            ),
          ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});
  final ProblemCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 116,
          height: 110,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImages.categoryCard(category),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: AppImages.iconFor(
                        category,
                        color: AppTheme.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.short,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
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
}

/// The new-report wizard. A single screen (not a pager) that walks through
/// category, photos, description, GPS, AI, and submission.
/// Submission assigns a unique complaint ID for tracking.
class NewReportPage extends StatefulWidget {
  const NewReportPage({super.key});

  @override
  State<NewReportPage> createState() => _NewReportPageState();
}

class _NewReportPageState extends State<NewReportPage> {
  final _desc = TextEditingController();
  final _keyword = TextEditingController();
  final _picker = ImagePicker();

  ProblemCategory? _category;
  XFile? _photo; // from capture / upload
  Uint8List? _photoBytes;
  bool _submitting = false;
  GpsPoint? _location; // map-space position
  String _locationLabel = 'Not set';
  AiGuess? _guess;
  bool _aiBusy = false;
  bool _locBusy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Pre-select a category if the landing passed one.
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is ProblemCategory && _category == null) {
      setState(() => _category = arg);
    }
  }

  @override
  void dispose() {
    _desc.dispose();
    _keyword.dispose();
    super.dispose();
  }

  void _message(String message) {
    if (mounted)
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _choosePhoto(ImageSource source) async {
    try {
      final x = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
      );
      if (x == null) return;
      final bytes = await x.readAsBytes();
      if (!mounted) return;
      setState(() {
        _photo = x;
        _photoBytes = bytes;
        _guess = null;
      });
    } catch (_) {
      if (source == ImageSource.camera) {
        await _choosePhoto(ImageSource.gallery);
      } else {
        _message('Could not open the image. Try another file.');
      }
    }
  }

  Future<void> _capture() => _choosePhoto(ImageSource.camera);
  Future<void> _upload() => _choosePhoto(ImageSource.gallery);

  Future<void> _captureGps() async {
    setState(() => _locBusy = true);
    try {
      final fix = await context.read<GpsService>().locate();
      if (mounted) _applyGps(fix.point, fix.label);
    } finally {
      if (mounted) setState(() => _locBusy = false);
    }
  }

  void _applyGps(GpsPoint p, String label) {
    setState(() {
      _location = p;
      _locationLabel = label;
    });
  }

  Future<void> _pickManual() async {
    final lat = TextEditingController();
    final lng = TextEditingController();
    final result = await showDialog<GpsPoint>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter coordinates'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: lat,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(labelText: 'Latitude'),
            ),
            TextField(
              controller: lng,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(labelText: 'Longitude'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final a = double.tryParse(lat.text);
              final b = double.tryParse(lng.text);
              if (a == null ||
                  b == null ||
                  !a.isFinite ||
                  !b.isFinite ||
                  a.abs() > 90 ||
                  b.abs() > 180) return;
              Navigator.pop(ctx, GpsPoint(a, b));
            },
            child: const Text('Use location'),
          ),
        ],
      ),
    );
    lat.dispose();
    lng.dispose();
    if (result != null && mounted)
      _applyGps(
        result,
        'Manual coordinates · ${result.latitude}, ${result.longitude}',
      );
  }

  Future<void> _runAi() async {
    if (_aiBusy) return;
    final service = context.read<AiProblemDetector>();
    final keyword = [
      _keyword.text.trim(),
      _desc.text.trim(),
    ].where((s) => s.isNotEmpty).join(' ');
    if (keyword.isEmpty &&
        (_photoBytes == null || !service.config.hasBackend)) {
      _message(
        'Describe the issue for offline identification, or configure an AI endpoint for photos.',
      );
      return;
    }
    setState(() => _aiBusy = true);
    try {
      final guess = await service.identifyFromPhoto(
        keyword: keyword,
        categoryHint: _category?.label,
        imageBytes: _photoBytes,
      );
      if (!mounted) return;
      setState(() {
        _guess = guess;
        _category = guess.category;
        if (_desc.text.trim().isEmpty) {
          _desc.text = '${guess.category.label} (suggested classification)';
        }
      });
    } catch (_) {
      _message('Identification failed. Please choose a category manually.');
    } finally {
      if (mounted) setState(() => _aiBusy = false);
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;

    if (_category == null || _location == null) {
      _message('Choose a category and set a location first.');
      return;
    }

    final state = context.read<AppState>();
    final impact = context.read<ImpactService>();
    final quests = context.read<QuestService>();

    final description = _desc.text.trim().isNotEmpty
        ? _desc.text.trim()
        : '${_category!.short} reported by you';

    final photo = _photoBytes;

    if (photo != null && photo.length > 350000) {
      _message('Please select a smaller photo or submit without a photo.');
      return;
    }

    setState(() => _submitting = true);

    dynamic result;

    try {
      result = await civic_backend.CivicApi.instance.request(
        'report',
        payload: {
          'category': _category!.label,
          'description': description,
          'lat': _location!.latitude,
          'lng': _location!.longitude,
          'neighbourhood': state.user.neighbourhood,
          if (photo != null)
            'image_base64': civic_encoding.base64Encode(photo),
        },
      );

      if (result is! Map || result['id'] == null) {
        throw Exception('Invalid complaint response.');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _submitting = false);
        _message('Submission failed: $e');
      }
      return;
    }

    final id = result['id'].toString();

    state.addProblem(
      CivicProblem(
        id: id,
        category: _category!,
        severity: Severity.medium,
        status: ProblemStatus.open,
        description: description,
        position: _location!,
        reportedAt: DateTime.tryParse(
          result['reported_at']?.toString() ?? '',
        ) ?? DateTime.now(),
        neighbourhood: state.user.neighbourhood,
        reporterName: state.user.name,
        aiLabel: _guess?.category.short,
        photoHint: _photo != null ? 'Selected photo' : _category!.short,
        photoBytes: _photoBytes,
        mine: true,
      ),
    );

    try {
      await impact.recordReport();
      await quests.recordProgress('q1', token: id);
      await state.awardPoints(10);
    } catch (_) {}

    if (!mounted) return;

    Navigator.of(context).pushReplacementNamed(
      '/report/detail',
      arguments: id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final when = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        title: const Text('New report'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pushNamed('/report'),
            child: const Text('Cancel'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ---- category ----
          SectionHeader(title: 'What is the problem?'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ProblemCategory.values
                .map(
                  (c) => ChoiceChip(
                    label: Text(c.short),
                    avatar: Icon(c.icon, size: 18),
                    selected: _category == c,
                    onSelected: (_) => setState(() => _category = c),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          // ---- photos ----
          SectionHeader(title: 'Add photos'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Web-safe thumbnail: on the browser the capture/upload
                  // returns an XFile whose path is not a loadable image, so
                  // we render a labelled placeholder instead.
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: (_photo != null)
                          ? AppTheme.accent.withOpacity(0.15)
                          : AppTheme.primary.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: _photoBytes != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.memory(
                              _photoBytes!,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Icon(Icons.image, color: AppTheme.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _photo == null ? 'No photo yet' : 'Photo added',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              icon: const Icon(Icons.photo_camera, size: 16),
                              label: const Text('Capture'),
                              onPressed: _capture,
                            ),
                            OutlinedButton.icon(
                              icon: const Icon(Icons.upload_file, size: 16),
                              label: const Text('Upload'),
                              onPressed: _upload,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // ---- description ----
          SectionHeader(title: 'Describe it'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                controller: _desc,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'What is happening and how serious does it look?',
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // ---- location + timestamp ----
          SectionHeader(title: 'Location & time'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _locationLabel,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (_locBusy)
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: _locBusy
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.my_location),
                          label: const Text('Auto-capture GPS'),
                          onPressed: _locBusy ? null : _captureGps,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.pin_drop),
                          label: const Text('Pick manually'),
                          onPressed: _pickManual,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(
                        'Recorded ${when.day}/${when.month} '
                        '${when.hour}:${when.minute.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // ---- AI identify + severity ----
          SectionHeader(title: 'AI-assisted identification'),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              context.read<AiProblemDetector>().config.hasBackend
                  ? 'Identify sends your selected image and description to the configured AI server.'
                  : 'Offline mode uses your description, not image recognition. Review the suggestion.',
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _keyword,
                    decoration: const InputDecoration(
                      hintText:
                          'Type a keyword for the photo, e.g. "overflowing dustbin"',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: _aiBusy
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.auto_awesome),
                          label: const Text('Identify problem'),
                          onPressed: _aiBusy ? null : _runAi,
                        ),
                      ),
                    ],
                  ),
                  if (_guess != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: AppTheme.accent,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            _guess!.note,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _SeverityChip(
                          label: 'Severity',
                          value: _guess!.severity.label,
                          color: AppTheme.severityColor(_guess!.severity.order),
                        ),
                        const SizedBox(width: 8),
                        _SeverityChip(
                          label: 'Category',
                          value: _guess!.category.short,
                          color: AppTheme.primary,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Submit report'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 52),
                backgroundColor: AppTheme.accent,
              ),
              onPressed: _submitting ? null : _submit,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'You will get a complaint id and can track it.',
              style: TextStyle(color: theme.textTheme.bodySmall?.color),
            ),
          ),
        ],
      ),
    );
  }
}

class _SeverityChip extends StatelessWidget {
  const _SeverityChip({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Track a complaint: status, timeline, and a resolve toggle.
class ProblemDetailPage extends StatelessWidget {
  const ProblemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final state = context.watch<AppState>();
    final p = state.problems
        .where((x) => x.id == id)
        .firstWhere((_) => true, orElse: () => Mock.problems.first);

    return Scaffold(
      appBar: AppBar(title: Text('Complaint ${p.id}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (p.photoBytes != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  p.photoBytes!,
                  height: 220,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppTheme.severityColor(
                            p.severity.order,
                          ).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          p.category.icon,
                          color: AppTheme.severityColor(p.severity.order),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.category.label,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Severity: ${p.severity.label} · '
                              'Neighbourhood: ${p.neighbourhood}',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(p.description),
                  if (p.aiLabel != null) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          size: 16,
                          color: AppTheme.accent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'AI identified: ${p.aiLabel}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _Meta(icon: Icons.person, text: p.reporterName),
                      const SizedBox(width: 16),
                      _Meta(
                        icon: Icons.remove_red_eye,
                        text: '${p.views} views',
                      ),
                      const SizedBox(width: 16),
                      _Meta(
                        icon: Icons.schedule,
                        text: p.reportedAt
                            .toLocal()
                            .toIso8601String()
                            .split('T')
                            .first,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Status + timeline
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      _StatusPill(status: p.status),
                      const SizedBox(width: 10),
                      const Text(
                        'Status',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        icon: Icon(
                          p.status == ProblemStatus.solved
                              ? Icons.refresh
                              : Icons.check_circle,
                        ),
                        label: Text(
                          p.status == ProblemStatus.solved
                              ? 'Reopen'
                              : 'Mark solved',
                        ),
                        onPressed: () async {
                          final impact = context.read<ImpactService>();
                          final quests = context.read<QuestService>();
                          state.toggleSolved(p.id);
                          if (p.status != ProblemStatus.solved) {
                            final recorded = await quests.recordProgress(
                              'q4',
                              token: p.id,
                            );
                            if (recorded) {
                              await impact.recordVerified();
                              await state.awardPoints(
                                5,
                              );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _Timeline(p: p),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.grey),
          const SizedBox(width: 5),
          Text(text,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
        ],
      );
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});
  final ProblemStatus status;
  @override
  Widget build(BuildContext context) {
    final c = AppTheme.statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(color: c, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.p});
  final CivicProblem p;

  @override
  Widget build(BuildContext context) {
    final steps = [
      ('Reported', DateTime.now().subtract(const Duration(days: 1)), true),
      (
        'Under review',
        DateTime.now().subtract(const Duration(hours: 8)),
        p.status != ProblemStatus.open,
      ),
      (
        'Escalated to ward office',
        DateTime.now().subtract(const Duration(hours: 1)),
        p.status != ProblemStatus.open,
      ),
      ('Resolved', DateTime.now(), p.status == ProblemStatus.solved),
    ];
    return Column(
      children: [
        for (final (label, at, done) in steps)
          Row(
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 9,
                    backgroundColor:
                        done ? AppTheme.accent : Colors.grey.shade300,
                    child: done
                        ? const Icon(Icons.check, size: 14, color: Colors.white)
                        : null,
                  ),
                  if (label != steps.last.$1)
                    Container(
                      width: 2,
                      height: 28,
                      color: done
                          ? AppTheme.accent.withOpacity(0.4)
                          : Colors.grey.shade300,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontWeight: done ? FontWeight.w600 : FontWeight.normal,
                        color: done ? Colors.black87 : Colors.grey.shade500,
                      ),
                    ),
                    Text(
                      at.toIso8601String().split('T').first,
                      style: const TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// ---- Image-rich problem row for landing page ----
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
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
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
                        const SizedBox(width: 8),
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
                        Text(
                          '${problem.neighbourhood} · ${problem.views} views',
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
            ),
          ],
        ),
      ),
    );
  }
}
