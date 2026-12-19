import 'package:geolocator/geolocator.dart';

import '../core/mock_data.dart';
import '../core/models/models.dart';

/// Location services. Uses the real [Geolocator] when permission + a secure
/// context are available; otherwise it degrades to a simulated fix so the map
/// and report flows keep working in a plain browser (where the browser's
/// geolocation may be denied or the page is not served over HTTPS).
class GpsService {
  GpsService();

  Future<bool> get isAvailable async {
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (_) {
      return false;
    }
  }

  /// Returns a real fix plus a human label, or a simulated one.
  Future<({GpsPoint point, String label, bool live})> locate() async {
    final available = await isAvailable;
    if (available) {
      try {
        final permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied)
          await Geolocator.requestPermission();
        final loc = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
        ).timeout(const Duration(seconds: 12));
        return (
          point: GpsPoint(loc.latitude, loc.longitude),
          label:
              'Live GPS · ${loc.latitude.toStringAsFixed(4)}, ${loc.longitude.toStringAsFixed(4)}',
          live: true,
        );
      } catch (_) {}
    }
    // Offline fallback: a stable simulated fix near the user's neighbourhood.
    return (
      point: Mock.myLocation,
      label:
          'Simulated · near ${Mock.user.neighbourhood} (allow location for a real fix)',
      live: false,
    );
  }

  void reverseLookup(GpsPoint p) {
    // A real deployment would call a geocoding endpoint; kept as a hook so the
    // map UI can display a readable place name.
  }
}
