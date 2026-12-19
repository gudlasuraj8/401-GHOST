import 'dart:math' as math;

/// Shared plumbing for the "real" services. Each service attempts the real
/// integration (network, GPS, local database) and, when that is unavailable
/// in the running environment, falls back to a deterministic mock so the app
/// still demos end-to-end in a plain browser with no keys and no backend.
class ServiceConfig {
  const ServiceConfig({this.baseUrl});

  /// Base URL of the real backend. When null, services use their offline
  /// fallback so the demo needs no server.
  final String? baseUrl;

  bool get hasBackend => baseUrl != null && baseUrl!.isNotEmpty;
  String url(String path) =>
      '$baseUrl${path.startsWith('/') ? path : '/$path'}';
}

/// The default configuration. A real deployment overrides [baseUrl] by
/// constructing `ServiceConfig(baseUrl: 'https://api.example.com')`.
const ServiceConfig defaultConfig = ServiceConfig();
const ServiceConfig visionConfig = ServiceConfig(
  baseUrl: String.fromEnvironment('CIVICLOOP_API_URL'),
);

/// A tiny deterministic RNG so "AI" and fallback results are stable and
/// repeatable for a given input — important for a demo that must not
/// surprise the reviewer.
class SeededRandom {
  SeededRandom(int seed) : _s = seed & 0x7fffffff;
  int _s;

  double nextDouble() {
    _s = (_s * 1103515245 + 12345) & 0x7fffffff;
    return _s / 0x7fffffff;
  }

  int nextInt(int max) =>
      (nextDouble() * max).floor().clamp(0, max - 1).toInt();

  /// Shuffles a list using this deterministic RNG (same semantics as
  /// `List.shuffle(math.Random)` but seeded).
  void shuffle<T>(List<T> list) {
    for (int i = list.length - 1; i > 0; i--) {
      final j = nextInt(i + 1);
      final tmp = list[i];
      list[i] = list[j];
      list[j] = tmp;
    }
  }
}

int hashSeed(String input) =>
    input.codeUnits.fold(17, (h, c) => (h * 31 + c) & 0x7fffffff);

/// Re-export so consumers can do `import 'service_base.dart'` and use `math`.
// ignore: unused_import
typedef MathRandom = math.Random;
