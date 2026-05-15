import 'package:gharse_mobile/domain/geo/lat_lng.dart';

/// A reverse-geocoded address. Pure value type.
class GeocodedAddress {
  const GeocodedAddress({
    required this.latLng,
    required this.displayName,
    this.houseNumber = '',
    this.road = '',
    this.suburb = '',
    this.city = '',
    this.pin = '',
    this.country = '',
  });

  final LatLng latLng;
  final String displayName;
  final String houseNumber;
  final String road;
  final String suburb;
  final String city;
  final String pin;
  final String country;

  /// Two-line render: line1 + locality. Useful for cards.
  String get shortLine {
    final parts = <String>[];
    final left = [houseNumber, road].where((s) => s.isNotEmpty).join(' ');
    if (left.isNotEmpty) parts.add(left);
    if (suburb.isNotEmpty) parts.add(suburb);
    return parts.isEmpty ? displayName : parts.join(', ');
  }
}

/// Geocoder — converts lat/lng ↔ structured address.
///
/// Pure interface — implementations live in `data/adapters/` and can be
/// Google, Nominatim, MapMyIndia, etc. Repositories depend on this
/// abstraction, never on a concrete provider.
abstract interface class Geocoder {
  Future<GeocodedAddress> reverse(LatLng latLng);
  Future<List<GeocodedAddress>> forward(String query);
}
