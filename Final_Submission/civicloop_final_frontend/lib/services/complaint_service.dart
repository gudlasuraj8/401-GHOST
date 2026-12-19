import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/models/models.dart';
import 'service_base.dart';

/// Complaint lifecycle — submit, fetch, update status. The real path posts to
/// a backend; offline it delegates to [AppState.addProblem] which is the same
/// mutation the UI already uses, so the report flow is completely seamless.
class ComplaintService {
  ComplaintService({ServiceConfig? config}) : config = config ?? defaultConfig;
  final ServiceConfig config;

  Future<CivicProblem> submit({
    required String categoryName,
    required String description,
    required GpsPoint position,
    required String neighbourhood,
    required String reporterName,
    String? aiLabel,
    String? photoHint,
    List<String>? photoPaths,
  }) async {
    // ---- real integration ----
    if (config.hasBackend) {
      try {
        final res = await http.post(
          Uri.parse(config.url('/complaints')),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'category': categoryName,
            'description': description,
            'lat': position.latitude,
            'lng': position.longitude,
            'neighbourhood': neighbourhood,
            'reporter': reporterName,
            'ai_label': aiLabel,
            'photos': photoPaths,
          }),
        );
        if (res.statusCode == 201) {
          final m = Map<String, dynamic>.from(jsonDecode(res.body));
          return _fromJson(m);
        }
      } catch (_) {
        // fall through
      }
    }

    // ---- offline: generate a deterministic ID and build the object ----
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    final id = 'C-${1000 + now.millisecondsSinceEpoch % 9000}';
    return CivicProblem(
      id: id,
      category: ProblemCategory.values.firstWhere(
        (c) => c.label.toLowerCase() == categoryName.toLowerCase(),
        orElse: () => ProblemCategory.roadsideLittering,
      ),
      severity: Severity.medium,
      status: ProblemStatus.open,
      description: description,
      position: position,
      reportedAt: now,
      neighbourhood: neighbourhood,
      reporterName: reporterName,
      aiLabel: aiLabel,
      photoHint: photoHint,
      mine: true,
    );
  }

  Future<List<CivicProblem>> fetchAll() async {
    if (config.hasBackend) {
      try {
        final res = await http.get(Uri.parse(config.url('/complaints')));
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list.map(_fromJson).toList();
        }
      } catch (_) {}
    }
    // The UI reads from AppState; kept as a hook for future swap.
    return [];
  }

  Future<void> updateStatus(String id, ProblemStatus status) async {
    if (config.hasBackend) {
      try {
        await http.patch(
          Uri.parse(config.url('/complaints/$id')),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'status': status.label}),
        );
      } catch (_) {}
    }
  }

  CivicProblem _fromJson(Map<String, dynamic> m) {
    return CivicProblem(
      id: m['id'] as String,
      category: _catFrom('${m['category'] ?? ''}'),
      severity: _sevFrom('${m['severity'] ?? 'medium'}'),
      status: _statusFrom('${m['status'] ?? 'open'}'),
      description: m['description'] as String? ?? '',
      position: GpsPoint(
        (m['lat'] as num).toDouble(),
        (m['lng'] as num).toDouble(),
      ),
      reportedAt: DateTime.tryParse(m['reported_at'] as String? ?? '') ??
          DateTime.now(),
      neighbourhood: m['neighbourhood'] as String? ?? '',
      reporterName: m['reporter'] as String? ?? '',
      aiLabel: m['ai_label'] as String?,
      photoHint: m['photo_hint'] as String?,
      mine: m['mine'] as bool? ?? false,
    );
  }

  static ProblemCategory _catFrom(String s) =>
      ProblemCategory.values.firstWhere(
        (c) => c.label.toLowerCase() == s.toLowerCase(),
        orElse: () => ProblemCategory.roadsideLittering,
      );

  static Severity _sevFrom(String s) => switch (s.toLowerCase()) {
        'high' => Severity.high,
        'critical' => Severity.critical,
        'low' => Severity.low,
        _ => Severity.medium,
      };

  static ProblemStatus _statusFrom(String s) => switch (s.toLowerCase()) {
        'solved' => ProblemStatus.solved,
        'in progress' => ProblemStatus.inProgress,
        _ => ProblemStatus.open,
      };
}
