import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/data/providers/infrastructure.dart';
import 'package:gharse_mobile/domain/geo/lat_lng.dart';
import 'package:gharse_mobile/domain/ports/geocoder.dart';
import 'package:gharse_mobile/domain/ports/location_probe.dart';

// Re-exports keep existing call sites working while the migration
// settles. Once features import from `domain/ports/...` directly, we'll
// retire this file.
export 'package:gharse_mobile/domain/geo/lat_lng.dart' show LatLng;
export 'package:gharse_mobile/domain/ports/geocoder.dart'
    show GeocodedAddress;
export 'package:gharse_mobile/domain/ports/location_probe.dart'
    show LocationPermissionResult;

/// LocationService — thin orchestrator that bundles the two location-
/// related ports for screens that want one handle.
///
/// New code can equally well inject `geocoderProvider` and
/// `locationProbeProvider` directly. This service stays for parity with
/// the existing screen call sites.
class LocationService {
  LocationService({
    required LocationProbe probe,
    required Geocoder geocoder,
  })  : _probe = probe,
        _geocoder = geocoder;

  final LocationProbe _probe;
  final Geocoder _geocoder;

  Future<LocationPermissionResult> requestPermission() =>
      _probe.requestPermission();

  Future<LatLng> getCurrentLatLng() => _probe.currentLatLng();

  Future<GeocodedAddress> reverseGeocode(LatLng latLng) =>
      _geocoder.reverse(latLng);

  Future<List<GeocodedAddress>> forwardGeocode(String query) =>
      _geocoder.forward(query);
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService(
    probe: ref.watch(locationProbeProvider),
    geocoder: ref.watch(geocoderProvider),
  );
});

/// LocationServiceException — preserved for `on LocationServiceException`
/// catch sites in the auth + map screens. Wraps any underlying adapter
/// error with a `.message` getter the screens already use.
///
/// Migration target: move call sites to catch concrete adapter
/// exceptions (`GeocoderException`) directly when we add the AppFailure
/// sealed union.
class LocationServiceException implements Exception {
  const LocationServiceException(this.message);
  final String message;
  @override
  String toString() => 'LocationServiceException: $message';
}
