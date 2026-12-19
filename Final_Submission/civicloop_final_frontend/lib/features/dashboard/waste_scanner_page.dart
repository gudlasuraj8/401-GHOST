import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../core/app_state.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/models/models.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/images.dart';
import '../../shared/widgets.dart';

/// Waste Scanner. Point the camera (or pick an image) at waste,
/// get an AI classification with recyclability, compostability, decomposition
/// time, and a reuse suggestion.
class WasteScannerPage extends StatefulWidget {
  const WasteScannerPage({super.key});

  @override
  State<WasteScannerPage> createState() => _WasteScannerPageState();
}

class _WasteScannerPageState extends State<WasteScannerPage> {
  final _picker = ImagePicker();
  XFile? _photo;
  Uint8List? _photoBytes;
  WasteAssessment? _result;
  bool _scanning = false;
  final _keywordCtrl = TextEditingController();

  @override
  void dispose() {
    _keywordCtrl.dispose();
    super.dispose();
  }

  void _message(String message) {
    if (mounted)
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _scan() async {
    if (_scanning) return;
    final scanner = context.read<WasteScanner>();
    final keyword = _keywordCtrl.text.trim();
    if (keyword.isEmpty &&
        (_photoBytes == null || !scanner.config.hasBackend)) {
      _message('Describe the waste item to use offline classification.');
      return;
    }
    final sound = context.read<SoundService>();
    final impact = context.read<ImpactService>();
    final quests = context.read<QuestService>();
    final appState = context.read<AppState>();
    final photo = _photoBytes;
    setState(() => _scanning = true);
    try {
      final assessment = await scanner.scan(
        keyword: keyword,
        imageBytes: photo,
      );
      if (!mounted) return;
      setState(() => _result = assessment);
      final token =
          keyword.isNotEmpty ? keyword.toLowerCase() : 'image-${photo?.length}';
      if (await quests.recordProgress('q2', token: token)) {
        await impact.recordScan();
        await appState.awardPoints(5);
      }
      await sound.success();
    } catch (_) {
      _message('Scan failed. Try describing the item again.');
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<void> _choosePhoto(ImageSource source) async {
    if (_scanning) return;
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
        _result = null;
      });
    } catch (_) {
      if (source == ImageSource.camera)
        await _choosePhoto(ImageSource.gallery);
      else
        _message('Could not open the photo.');
    }
  }

  Future<void> _pickPhoto() => _choosePhoto(ImageSource.gallery);
  Future<void> _capturePhoto() => _choosePhoto(ImageSource.camera);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Waste Scanner'),
        actions: [
          if (_result != null)
            IconButton(
              icon: const Icon(Icons.transform),
              tooltip: 'See transformations',
              onPressed: () => Navigator.of(
                context,
              ).pushNamed('/waste/transform', arguments: _result!.type),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          // Scanner header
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
                        Icons.qr_code_scanner,
                        color: AppTheme.primary,
                      ),
                      const SizedBox(width: 8),
                      const Flexible(
                        child: Text(
                          'Waste Classification',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.read<WasteScanner>().config.hasBackend
                        ? 'Select a photo or describe an item. Identify sends the input to the configured AI server.'
                        : 'Offline mode: describe an item for a keyword-based classification. The photo is a local preview, not AI vision.',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Photo area
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Thumbnail
                  Container(
                    width: double.maxFinite,
                    height: 200,
                    decoration: BoxDecoration(
                      color: (_photo != null)
                          ? AppTheme.accent.withOpacity(0.15)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: _photo != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              _photoBytes!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.image,
                                size: 64,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_a_photo,
                                size: 48,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'No photo yet',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.photo_camera),
                          label: const Text('Capture'),
                          onPressed: _capturePhoto,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.upload_file),
                          label: const Text('Upload'),
                          onPressed: _pickPhoto,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Keyword input + scan button
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _keywordCtrl,
                    decoration: const InputDecoration(
                      hintText:
                          'Describe the waste (e.g., "plastic water bottle")',
                      prefixIcon: Icon(Icons.auto_awesome),
                    ),
                    onSubmitted: (_) => _scan(),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.maxFinite,
                    child: FilledButton.icon(
                      icon: _scanning
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.auto_awesome),
                      label: Text(_scanning ? 'Scanning...' : 'Identify Waste'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 50),
                        backgroundColor: AppTheme.accent,
                      ),
                      onPressed: _scanning ? null : _scan,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Result
          if (_result != null) ...[
            _ResultCard(result: _result!),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => Navigator.of(
                context,
              ).pushNamed('/waste/transform', arguments: _result!.type),
              icon: const Icon(Icons.transform),
              label: const Text('Explore reuse ideas'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});
  final WasteAssessment result;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(
                  result.image,
                  height: 160,
                  width: double.maxFinite,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 160,
                    color: AppTheme.primary.withOpacity(0.1),
                    child: Center(
                      child: Icon(
                        Icons.image,
                        size: 48,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    result.type,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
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
                  result.isLive
                      ? 'Server classification'
                      : 'Offline description-based estimate',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 10),
                // Badges
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (result.recyclable)
                      _BadgeChip(
                        Icons.recycling,
                        'Recyclable',
                        Colors.blue.shade700,
                      ),
                    if (result.compostable)
                      _BadgeChip(Icons.eco, 'Compostable', AppTheme.accent),
                    if (!result.recyclable && !result.compostable)
                      _BadgeChip(
                        Icons.help_outline,
                        'Check local disposal rules',
                        Colors.grey.shade700,
                      ),
                    _BadgeChip(
                      Icons.timer,
                      result.decomposition,
                      Colors.orange.shade700,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Suggestion
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      color: AppTheme.accent,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Suggestion: ${result.suggestion}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                if (result.composition.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Typical composition:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: result.composition
                        .map(
                          (c) => Chip(
                            label: Text(
                              c,
                              style: const TextStyle(fontSize: 11),
                            ),
                            backgroundColor: AppTheme.primary.withOpacity(0.1),
                            side: BorderSide(
                              color: AppTheme.primary.withOpacity(0.3),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip(this.icon, this.label, this.color);
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      );
}
