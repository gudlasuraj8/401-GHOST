import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../core/models/models.dart';
import '../core/mock_data.dart';

/// Map integration. On web the app uses a stylized painted canvas by default.
/// When a Google Maps API key is provided and the platform supports it, this
/// service hands off to a real [GoogleMap] widget. The two views share the
/// same problem/POI data model so the rest of the app doesn't change.
class MapService {
  MapService({this.apiKey});
  final String? apiKey;

  bool get canUseRealMap => apiKey != null && apiKey!.isNotEmpty;

  /// A real Google Map widget — only meaningful when [canUseRealMap] is true.
  Widget buildRealMap({
    required List<CivicProblem> problems,
    required List<MapPoint> pois,
    required GpsPoint myLocation,
    required ValueChanged<LatLng> onCameraMove,
    required Set<Marker> Function(List<CivicProblem>, List<MapPoint>, GpsPoint)
        buildMarkers,
  }) {
    if (!canUseRealMap) {
      return const Center(child: Text('Real map unavailable (no API key)'));
    }
    // The real map is built by the caller (in map_page.dart) using the
    // supplied marker builder. This class just centralises the API key and
    // capability check so the feature module stays clean.
    throw UnimplementedError('Use the builder in map_page.dart');
  }

  /// Deterministic offline camera position: centre on the user's simulated
  /// neighbourhood with a fixed zoom so screenshots and tests are stable.
  CameraPosition get defaultPosition => CameraPosition(
        target: LatLng(Mock.myLocation.latitude, Mock.myLocation.longitude),
        zoom: 15.5,
      );
}
