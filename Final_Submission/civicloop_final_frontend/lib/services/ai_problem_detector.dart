import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../core/mock_data.dart';
import '../core/models/models.dart';
import 'service_base.dart';

/// Identifies a civic problem category + severity from a photo keyword (and
/// optionally an image). The "real" path calls a vision API at [config].
/// baseUrl; when there is no backend it falls back to the deterministic
/// keyword classifier so the report flow always works offline.
class AiProblemDetector {
  AiProblemDetector({ServiceConfig? config}) : config = config ?? visionConfig;
  final ServiceConfig config;

  Future<AiGuess> identifyFromPhoto({
    required String keyword,
    String? categoryHint,
    Uint8List? imageBytes,
  }) async {
    // ---- real integration ----
    if (config.hasBackend) {
      try {
        final res = await http
            .post(
              Uri.parse(config.url('/ai/identify')),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'keyword': keyword,
                'hint': categoryHint,
                if (imageBytes != null)
                  'image_base64': base64Encode(imageBytes),
              }),
            )
            .timeout(const Duration(seconds: 15));
        if (res.statusCode == 200) {
          final m = Map<String, dynamic>.from(jsonDecode(res.body));
          final cat = _fromName('${m['category'] ?? ''}');
          final sev = _sevFrom('${m['severity'] ?? 'medium'}');
          return AiGuess(
            category: cat,
            severity: sev,
            confidence: ((m['confidence'] as num?) ?? 0).clamp(0, 1).toDouble(),
            isLive: true,
            note: '${m['note'] ?? 'Detected ${cat.short}.'}',
          );
        }
      } catch (_) {
        // fall through to the offline classifier
      }
    }

    // ---- deterministic offline fallback ----
    if (keyword.trim().isEmpty && categoryHint == null) {
      throw StateError('Provide a description for offline classification.');
    }
    await Future.delayed(const Duration(milliseconds: 450));
    return Mock.identifyProblem(keyword: keyword, categoryHint: categoryHint);
  }

  static ProblemCategory _fromName(String name) {
    for (final c in ProblemCategory.values) {
      if (name.isNotEmpty &&
          (c.label.toLowerCase().contains(name.toLowerCase()) ||
              c.name.toLowerCase() == name.toLowerCase())) {
        return c;
      }
    }
    return ProblemCategory.roadsideLittering;
  }

  static Severity _sevFrom(String s) {
    switch (s.toLowerCase()) {
      case 'high':
        return Severity.high;
      case 'critical':
        return Severity.critical;
      case 'low':
        return Severity.low;
      default:
        return Severity.medium;
    }
  }
}
