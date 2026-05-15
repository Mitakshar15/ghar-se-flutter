import 'package:gharse_mobile/domain/geo/lat_lng.dart';

/// LocationPermissionResult — what the UI cares about, regardless of
/// which underlying SDK (geolocator, location, native) is in use.
enum LocationPermissionResult {
  granted,
  denied,
  deniedForever,
  serviceDisabled,
}

/// LocationProbe — asks the platform for the user's current coordinates
/// + permission state. Adapters live in `data/adapters/`.
abstract interface class LocationProbe {
  /// Checks/asks for foreground location permission.
  Future<LocationPermissionResult> requestPermission();

  /// Returns the device's best-effort current position. Callers MUST
  /// have a granted permission first.
  Future<LatLng> currentLatLng();
}
