import 'package:dio/dio.dart';
import 'package:gharse_mobile/data/adapters/google_geocoder.dart'
    show GeocoderException;
import 'package:gharse_mobile/domain/geo/lat_lng.dart';
import 'package:gharse_mobile/domain/ports/geocoder.dart';

/// NominatimGeocoder — OSM-hosted free geocoder.
///
/// No API key. Rate-limited to ~1 req/sec. Requires a descriptive
/// User-Agent (Nominatim's usage policy). Falls back here when no
/// Google key is configured.
class NominatimGeocoder implements Geocoder {
  NominatimGeocoder({Dio? dio}) : _dio = dio ?? _defaultDio();

  static const _base = 'https://nominatim.openstreetmap.org';
  static const _userAgent =
      'GharSe/1.0 (https://gharse.com; ops@gharse.com)';
  final Dio _dio;

  static Dio _defaultDio() => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 6),
          receiveTimeout: const Duration(seconds: 8),
          headers: const {
            'User-Agent': _userAgent,
            'Accept': 'application/json',
          },
        ),
      );

  @override
  Future<GeocodedAddress> reverse(LatLng latLng) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '$_base/reverse',
      queryParameters: {
        'format': 'jsonv2',
        'lat': latLng.latitude,
        'lon': latLng.longitude,
        'zoom': 18,
        'addressdetails': 1,
        'accept-language': 'en',
      },
    );
    final data = res.data;
    if (data == null) {
      throw const GeocoderException('Empty Nominatim response');
    }
    final addr =
        (data['address'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    return GeocodedAddress(
      latLng: latLng,
      displayName: (data['display_name'] as String?) ?? '',
      houseNumber: (addr['house_number'] as String?) ?? '',
      road: (addr['road'] as String?) ??
          (addr['pedestrian'] as String?) ??
          '',
      suburb: (addr['suburb'] as String?) ??
          (addr['neighbourhood'] as String?) ??
          (addr['village'] as String?) ??
          '',
      city: (addr['city'] as String?) ??
          (addr['town'] as String?) ??
          (addr['village'] as String?) ??
          (addr['state_district'] as String?) ??
          '',
      pin: (addr['postcode'] as String?) ?? '',
      country: (addr['country'] as String?) ?? '',
    );
  }

  @override
  Future<List<GeocodedAddress>> forward(String query) async {
    if (query.trim().isEmpty) return const [];
    final res = await _dio.get<List<dynamic>>(
      '$_base/search',
      queryParameters: {
        'format': 'jsonv2',
        'q': query.trim(),
        'limit': 5,
        'addressdetails': 1,
        'countrycodes': 'in',
        'accept-language': 'en',
      },
    );
    final list = res.data ?? const [];
    return list.whereType<Map<String, dynamic>>().map(_fromHit).toList();
  }

  GeocodedAddress _fromHit(Map<String, dynamic> hit) {
    final addr =
        (hit['address'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    final lat = double.tryParse((hit['lat'] as String?) ?? '') ?? 0;
    final lng = double.tryParse((hit['lon'] as String?) ?? '') ?? 0;
    return GeocodedAddress(
      latLng: LatLng(lat, lng),
      displayName: (hit['display_name'] as String?) ?? '',
      houseNumber: (addr['house_number'] as String?) ?? '',
      road: (addr['road'] as String?) ?? '',
      suburb: (addr['suburb'] as String?) ??
          (addr['neighbourhood'] as String?) ??
          (addr['village'] as String?) ??
          '',
      city: (addr['city'] as String?) ??
          (addr['town'] as String?) ??
          (addr['village'] as String?) ??
          '',
      pin: (addr['postcode'] as String?) ?? '',
      country: (addr['country'] as String?) ?? '',
    );
  }
}
