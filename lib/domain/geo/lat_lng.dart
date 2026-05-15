import 'package:meta/meta.dart';

/// Pure-Dart geographic coordinate.
///
/// Defined in `domain/` so the domain layer never imports a maps SDK.
/// Adapters at the edge (map widgets, geocoding HTTP layer) translate
/// to/from the SDK's own `LatLng` type.
///
/// Equality is value-based so Riverpod families and Set lookups behave
/// predictably.
@immutable
class LatLng {
  const LatLng(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LatLng &&
          other.latitude == latitude &&
          other.longitude == longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);

  @override
  String toString() => 'LatLng($latitude, $longitude)';
}
