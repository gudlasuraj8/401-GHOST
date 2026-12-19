import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme.dart';
import '../../core/app_state.dart';
import '../../services/services.dart';
import '../../shared/widgets.dart';

/// Waste Transformation. Shows creative reuse/upcycling ideas
/// for a waste type, each with an image, description, and XP reward.
class WasteTransformationPage extends StatefulWidget {
  const WasteTransformationPage({super.key});

  @override
  State<WasteTransformationPage> createState() =>
      _WasteTransformationPageState();
}

class _WasteTransformationPageState extends State<WasteTransformationPage> {
  String _wasteType = 'Mixed';
  List<TransformationIdea> _ideas = [];
  bool _loading = true;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is String && arg.isNotEmpty) {
      _wasteType = arg;
    }
    _load();
  }

  Future<void> _load() async {
    final service = context.read<WasteTransformation>();
    final type = _wasteType;
    final ideas = await service.suggestFor(type);
    if (!mounted || type != _wasteType) return;
    setState(() {
      _ideas = ideas;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transform $_wasteType')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
        children: [
          // Header
          Card(
            color: AppTheme.primary.withOpacity(0.08),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.transform,
                    color: AppTheme.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upcycle $_wasteType',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Creative ways to give this material a second life. '
                          'Each idea earns you bonus XP!',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Follow local recycling rules and use professionals for industrial methods.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Explore another material:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      'Plastic',
                      'Organic',
                      'Paper',
                      'Glass',
                      'Metal',
                      'E-waste',
                      'Mixed',
                    ]
                        .map(
                          (t) => ChoiceChip(
                            label: Text(t),
                            selected: _wasteType == t,
                            onSelected: (_) {
                              setState(() {
                                _wasteType = t;
                                _loading = true;
                              });
                              _load();
                            },
                            selectedColor: AppTheme.primary.withOpacity(
                              0.2,
                            ),
                            labelStyle: TextStyle(
                              color: _wasteType == t
                                  ? AppTheme.primary
                                  : Colors.black87,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Use safe materials and follow local disposal rules. Industrial processing, glass breaking, battery dismantling and metal casting require qualified facilities.',
              style: TextStyle(fontSize: 12),
            ),
          ),
          // Ideas
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else
            ..._ideas.map(
              (idea) =>
                  _IdeaCard(key: ValueKey(_wasteType + idea.title), idea: idea),
            ),
        ],
      ),
    );
  }
}

class _IdeaCard extends StatefulWidget {
  const _IdeaCard({super.key, required this.idea});
  final TransformationIdea idea;
  @override
  State<_IdeaCard> createState() => _IdeaCardState();
}

class _IdeaCardState extends State<_IdeaCard> {
  TransformationIdea get idea => widget.idea;
  bool _saved = false;
  bool _done = false;
  bool _busy = true;
  String get _id => hashSeed(idea.title).toString();
  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    final db = context.read<DatabaseService>();
    final saved = await db.getBool('idea_saved_$_id') ?? false;
    final done = await db.getBool('idea_done_$_id') ?? false;
    if (mounted)
      setState(() {
        _saved = saved;
        _done = done;
        _busy = false;
      });
  }

  Future<void> _save() async {
    final db = context.read<DatabaseService>();
    await db.setBool('idea_saved_$_id', !_saved);
    if (mounted) setState(() => _saved = !_saved);
  }

  Future<void> _complete() async {
    if (_busy || _done) return;
    final db = context.read<DatabaseService>();
    final state = context.read<AppState>();
    setState(() => _busy = true);
    await db.setBool('idea_done_$_id', true);
    await state.awardPoints(0, xpEarned: idea.xpReward);
    if (mounted)
      setState(() {
        _done = true;
        _busy = false;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Stack(
            children: [
              Image.network(
                idea.image,
                height: 180,
                width: double.maxFinite,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 180,
                  color: AppTheme.primary.withOpacity(0.1),
                  child: Center(
                    child: Icon(idea.icon, size: 48, color: AppTheme.primary),
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(idea.icon, color: Colors.white, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        '+${idea.xpReward} XP',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  idea.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(idea.description, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: Icon(
                          _saved ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                        ),
                        label: Text(_saved ? 'Saved' : 'Save idea'),
                        onPressed: _busy ? null : _save,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        icon: const Icon(Icons.check_circle_outline, size: 18),
                        label: Text(_done ? 'Completed' : 'I did this!'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                        ),
                        onPressed: _busy || _done ? null : _complete,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
