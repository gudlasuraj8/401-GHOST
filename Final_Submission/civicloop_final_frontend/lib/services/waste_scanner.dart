import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../core/models/models.dart';
import 'service_base.dart';

/// Scans a waste photo and returns a structured classification. The real path
/// calls a vision model; offline it returns a deterministic, seeded result so
/// the waste-scan button on the dashboard always produces a believable card.
class WasteScanner {
  WasteScanner({ServiceConfig? config}) : config = config ?? visionConfig;
  final ServiceConfig config;

  Future<WasteAssessment> scan({
    required String keyword,
    Uint8List? imageBytes,
  }) async {
    // ---- real integration ----
    if (config.hasBackend) {
      try {
        final res = await http
            .post(
              Uri.parse(config.url('/waste/scan')),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'keyword': keyword,
                if (imageBytes != null)
                  'image_base64': base64Encode(imageBytes),
              }),
            )
            .timeout(const Duration(seconds: 15));
        if (res.statusCode == 200) {
          final m = Map<String, dynamic>.from(jsonDecode(res.body));
          return WasteAssessment(
            type: m['type'] as String? ?? 'Mixed',
            image: m['image'] as String? ?? '',
            recyclable: m['recyclable'] as bool? ?? false,
            compostable: m['compostable'] as bool? ?? false,
            decomposition: m['decomposition'] as String? ?? 'Unknown',
            suggestion: m['suggestion'] as String? ?? 'Segregate at source.',
            composition: List<String>.from(m['composition'] ?? []),
            isLive: true,
          );
        }
      } catch (_) {}
    }

    // ---- deterministic offline fallback ----
    if (keyword.trim().isEmpty) {
      throw StateError('Provide a description for offline classification.');
    }
    await Future.delayed(const Duration(milliseconds: 600));
    final text = keyword.toLowerCase();
    bool has(List<String> words) => words.any((w) => text.contains(w));
    final type = has([
      'electronic',
      'battery',
      'phone',
      'computer',
      'circuit',
      'e-waste',
    ])
        ? 'E-waste'
        : has([
            'food',
            'vegetable',
            'fruit',
            'organic',
            'leaf',
            'peel',
            'compost',
          ])
            ? 'Organic'
            : has(['plastic', 'pet bottle', 'poly', 'wrapper'])
                ? 'Plastic'
                : has(['paper', 'cardboard', 'newspaper', 'carton'])
                    ? 'Paper'
                    : has(['glass', 'jar'])
                        ? 'Glass'
                        : has([
                            'metal',
                            'aluminium',
                            'aluminum',
                            'steel',
                            'tin',
                            'can'
                          ])
                            ? 'Metal'
                            : 'Mixed';
    final recyclable = ['Plastic', 'Paper', 'Glass', 'Metal'].contains(type);
    final compostable = type == 'Organic';

    final decompMap = {
      'Plastic': '450+ years',
      'Organic': '2–6 weeks (compost)',
      'Paper': '2–6 weeks',
      'Glass': '1 million+ years',
      'Metal': '50–200 years',
      'E-waste': 'Varies; recycle properly',
      'Mixed': 'Depends on material',
    };

    final suggestions = {
      'Plastic': 'Rinse and put in the blue bin.',
      'Organic': 'Compost at home or drop at the green bin.',
      'Paper': 'Flatten and put in the blue bin.',
      'Glass': 'Rinse; bottle banks accept it.',
      'Metal': 'Recycle — metal is infinitely recyclable.',
      'E-waste': 'Take to an e-waste collection point.',
      'Mixed':
          'Describe or separate the item before disposal; follow local collection rules.',
    };

    return WasteAssessment(
      type: type,
      image: 'https://picsum.photos/seed/waste-$type/480/480',
      recyclable: recyclable,
      compostable: compostable,
      decomposition: decompMap[type]!,
      suggestion: suggestions[type]!,
      composition: _compositionFor(type),
    );
  }

  static List<String> _compositionFor(String type) {
    switch (type) {
      case 'Plastic':
        return ['PET', 'HDPE', 'Film'];
      case 'Organic':
        return ['Food', 'Garden', 'Wood'];
      case 'Paper':
        return ['Cardboard', 'Newsprint', 'Office'];
      case 'Glass':
        return ['Clear', 'Green', 'Brown'];
      case 'Metal':
        return ['Aluminium', 'Steel'];
      case 'E-waste':
        return ['PCB', 'Battery', 'Cable'];
      default:
        return ['Mixed'];
    }
  }
}
