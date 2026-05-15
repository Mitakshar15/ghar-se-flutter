import 'package:geolocator/geolocator.dart';
import 'package:gharse_mobile/domain/geo/lat_lng.dart';
import 'package:gharse_mobile/domain/ports/location_probe.dart';

/// LocationProbe adapter backed by the `geolocator` plugin.
///
/// Sole job: collapse geolocator's many permission states into our 4-bucket
/// `LocationPermissionResult`, and translate `Position` → domain `LatLng`.
class GeolocatorLocationProbe implements LocationProbe {
  const GeolocatorLocationProbe();

  @override
  Future<LocationPermissionResult> requestPermission() async {
    final serviceOn = await Geolocator.isLocationServiceEnabled();
    if (!serviceOn) return LocationPermissionResult.serviceDisabled;

    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    return switch (perm) {
      LocationPermission.always ||
      LocationPermission.whileInUse =>
        LocationPermissionResult.granted,
      LocationPermission.deniedForever =>
        LocationPermissionResult.deniedForever,
      LocationPermission.denied ||
      LocationPermission.unableToDetermine =>
        LocationPermissionResult.denied,
    };
  }

  @override
  Future<LatLng> currentLatLng() async {
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 12),
      ),
    );
    return LatLng(pos.latitude, pos.longitude);
  }
}
