import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/domain/geo/lat_lng.dart';
import 'package:gharse_mobile/widgets/map/lat_lng_x.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

/// Default centre for the marketplace — Sirsi, Karnataka.
const sirsiCentre = LatLng(14.6212, 74.8354);

/// GsMapPreview — Google Maps preview with a fixed saffron pin at [centre].
///
/// Public API uses our domain `LatLng`. The Google Maps SDK type stays
/// inside this file. Swap to a different maps provider = rewrite this
/// one widget; the rest of the app is untouched.
class GsMapPreview extends StatefulWidget {
  const GsMapPreview({
    super.key,
    this.centre = sirsiCentre,
    this.height = 160,
    this.zoom = 15,
    this.interactive = true,
    this.onCenterChanged,
  });

  final LatLng centre;
  final double height;
  final double zoom;
  final bool interactive;
  final ValueChanged<LatLng>? onCenterChanged;

  @override
  State<GsMapPreview> createState() => _GsMapPreviewState();
}

class _GsMapPreviewState extends State<GsMapPreview> {
  gmaps.GoogleMapController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            gmaps.GoogleMap(
              initialCameraPosition: gmaps.CameraPosition(
                target: widget.centre.toGmaps(),
                zoom: widget.zoom,
              ),
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              compassEnabled: false,
              mapToolbarEnabled: false,
              scrollGesturesEnabled: widget.interactive,
              zoomGesturesEnabled: widget.interactive,
              rotateGesturesEnabled: widget.interactive,
              tiltGesturesEnabled: false,
              onMapCreated: (c) => _controller = c,
              onCameraMove: (pos) =>
                  widget.onCenterChanged?.call(pos.target.toDomain()),
            ),
            const IgnorePointer(child: _SaffronPin()),
          ],
        ),
      ),
    );
  }
}

class _SaffronPin extends StatelessWidget {
  const _SaffronPin();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: GsColors.saffron,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x55000000),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.location_on,
              color: Colors.white, size: 20),
        ),
        Container(
          margin: const EdgeInsets.only(top: 2),
          width: 12,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}
