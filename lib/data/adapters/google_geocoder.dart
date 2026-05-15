import 'package:dio/dio.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/domain/geo/lat_lng.dart';
import 'package:gharse_mobile/domain/ports/geocoder.dart';

/// GoogleGeocoder — adapter backed by the Google Maps Geocoding HTTP API.
///
/// Requires `Env.googleMapsApiKey`. Restrict the key in Google Cloud
/// Console by Android package name + SHA-1 fingerprint.
class GoogleGeocoder implements Geocoder {
  GoogleGeocoder({Dio? dio}) : _dio = dio ?? _defaultDio();

  static const _base = 'https://maps.googleapis.com/maps/api/geocode';
  final Dio _dio;

  static Dio _defaultDio() => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 6),
          receiveTimeout: const Duration(seconds: 8),
          headers: const {'Accept': 'application/json'},
        ),
      );

  @override
  Future<GeocodedAddress> reverse(LatLng latLng) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '$_base/json',
      queryParameters: {
        'latlng': '${latLng.latitude},${latLng.longitude}',
        'key': Env.googleMapsApiKey,
        'language': 'en',
        'region': 'in',
      },
    );
    final data = res.data;
    if (data == null || data['status'] != 'OK') {
      throw GeocoderException('Google reverse geocode: ${data?['status']}');
    }
    final results = (data['results'] as List<dynamic>?) ?? const [];
    if (results.isEmpty) throw const GeocoderException('No results');
    return _fromHit(results.first as Map<String, dynamic>, fallback: latLng);
  }

  @override
  Future<List<GeocodedAddress>> forward(String query) async {
    if (query.trim().isEmpty) return const [];
    final res = await _dio.get<Map<String, dynamic>>(
      '$_base/json',
      queryParameters: {
        'address': query.trim(),
        'key': Env.googleMapsApiKey,
        'components': 'country:in',
        'language': 'en',
      },
    );
    final data = res.data;
    if (data == null || data['status'] != 'OK') return const [];
    final results = (data['results'] as List<dynamic>?) ?? const [];
    return results
        .whereType<Map<String, dynamic>>()
        .map((r) => _fromHit(r, fallback: const LatLng(0, 0)))
        .take(5)
        .toList();
  }

  GeocodedAddress _fromHit(
    Map<String, dynamic> hit, {
    required LatLng fallback,
  }) {
    final geom = (hit['geometry'] as Map<String, dynamic>?)
        ?.cast<String, dynamic>();
    final loc = (geom?['location'] as Map<String, dynamic>?)
        ?.cast<String, dynamic>();
    final lat = (loc?['lat'] as num?)?.toDouble() ?? fallback.latitude;
    final lng = (loc?['lng'] as num?)?.toDouble() ?? fallback.longitude;
    final components =
        (hit['address_components'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>();

    String pick(List<String> types) {
      for (final c in components) {
        final t = (c['types'] as List<dynamic>? ?? const []).cast<String>();
        if (types.any(t.contains)) {
          return (c['long_name'] as String?) ?? '';
        }
      }
      return '';
    }

    return GeocodedAddress(
      latLng: LatLng(lat, lng),
      displayName: (hit['formatted_address'] as String?) ?? '',
      houseNumber: pick(['street_number']),
      road: pick(['route']),
      suburb: pick([
        'sublocality_level_2',
        'sublocality_level_1',
        'sublocality',
        'neighborhood',
      ]),
      city: pick(['locality', 'administrative_area_level_2']),
      pin: pick(['postal_code']),
      country: pick(['country']),
    );
  }
}

class GeocoderException implements Exception {
  const GeocoderException(this.message);
  final String message;
  @override
  String toString() => 'GeocoderException: $message';
}
