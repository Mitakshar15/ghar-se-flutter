import 'package:gharse_mobile/domain/geo/lat_lng.dart' as gs;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

/// LatLng conversion shims. Keep these in `widgets/map/` so domain code
/// never touches the maps SDK. Convert at the edge — domain `LatLng`
/// inside, `gmaps.LatLng` only when crossing into a Google Maps widget /
/// CameraUpdate / Marker call.
extension DomainLatLngX on gs.LatLng {
  gmaps.LatLng toGmaps() => gmaps.LatLng(latitude, longitude);
}

extension GmapsLatLngX on gmaps.LatLng {
  gs.LatLng toDomain() => gs.LatLng(latitude, longitude);
}
