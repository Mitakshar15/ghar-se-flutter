import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/services/location_service.dart';
import 'package:gharse_mobile/widgets/map/gs_map_preview.dart' show sirsiCentre;
import 'package:gharse_mobile/widgets/map/lat_lng_x.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

/// PickOnMapScreen — full-bleed Google Maps with a fixed centre pin.
/// As the user pans, we debounce-reverse-geocode the new centre and show
/// the address in a bottom card. "Confirm" saves it and routes to the
/// editor so the user can label/refine it.
class PickOnMapScreen extends ConsumerStatefulWidget {
  const PickOnMapScreen({this.initialCentre, super.key});
  final LatLng? initialCentre;

  @override
  ConsumerState<PickOnMapScreen> createState() => _PickOnMapScreenState();
}

class _PickOnMapScreenState extends ConsumerState<PickOnMapScreen> {
  final _completer = Completer<gmaps.GoogleMapController>();
  Timer? _debounce;
  LatLng? _centre;
  GeocodedAddress? _address;
  bool _looking = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _centre = widget.initialCentre ?? sirsiCentre;
    unawaited(_geocode(_centre!));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onCameraMoved(LatLng next) {
    _centre = next;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      unawaited(_geocode(next));
    });
  }

  Future<void> _geocode(LatLng at) async {
    setState(() {
      _looking = true;
      _error = null;
    });
    try {
      final addr = await ref.read(locationServiceProvider).reverseGeocode(at);
      if (!mounted) return;
      setState(() {
        _address = addr;
        _looking = false;
      });
    } on LocationServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _looking = false;
        _error = e.message;
      });
    }
  }

  Future<void> _confirm() async {
    final addr = _address;
    if (addr == null) return;
    final house = addr.houseNumber;
    final line1 = [house, addr.road]
        .where((s) => s.isNotEmpty)
        .join(' ')
        .trim();

    final saved = await ref.read(addressRepositoryProvider).upsert(
          Address(
            id: '',
            label: 'Pinned location',
            line1: line1.isEmpty ? addr.suburb : line1,
            line2: line1.isEmpty ? '' : addr.suburb,
            city: addr.city.isEmpty ? 'Sirsi' : addr.city,
            pin: addr.pin,
            lat: addr.latLng.latitude,
            lng: addr.latLng.longitude,
          ),
        );
    ref.invalidate(addressesProvider);
    if (!mounted) return;
    context.go('${GsRoutes.addresses}/${saved.id}/edit');
  }

  @override
  Widget build(BuildContext context) {
    final centre = _centre ?? sirsiCentre;
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: Stack(
        children: [
          gmaps.GoogleMap(
            initialCameraPosition: gmaps.CameraPosition(
              target: centre.toGmaps(),
              zoom: 16,
            ),
            onMapCreated: _completer.complete,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            compassEnabled: false,
            mapToolbarEnabled: false,
            tiltGesturesEnabled: false,
            onCameraMove: (pos) => _onCameraMoved(pos.target.toDomain()),
          ),
          // Fixed-centre saffron pin — map slides under it.
          const Center(child: IgnorePointer(child: _SaffronPin())),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(GsSpacing.md),
              child: Row(
                children: [
                  _CircleAction(
                    icon: Icons.arrow_back,
                    onTap: () => context.pop(),
                  ),
                  const Spacer(),
                  _CircleAction(
                    icon: Icons.my_location,
                    onTap: _recenterOnMe,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: _AddressCard(
                looking: _looking,
                address: _address,
                error: _error,
                onConfirm: _confirm,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _recenterOnMe() async {
    final svc = ref.read(locationServiceProvider);
    final perm = await svc.requestPermission();
    if (perm != LocationPermissionResult.granted) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_explainPerm(perm))),
      );
      return;
    }
    try {
      final pos = await svc.getCurrentLatLng();
      final c = await _completer.future;
      await c.animateCamera(
        gmaps.CameraUpdate.newLatLngZoom(pos.toGmaps(), 17),
      );
      _onCameraMoved(pos);
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not get GPS: $e')),
      );
    }
  }

  String _explainPerm(LocationPermissionResult perm) => switch (perm) {
        LocationPermissionResult.serviceDisabled =>
          'Phone GPS is off. Turn it on in Settings.',
        LocationPermissionResult.deniedForever =>
          'Location access blocked. Enable it from Settings > Apps > Ghar Se.',
        LocationPermissionResult.denied =>
          'Location permission denied.',
        LocationPermissionResult.granted => '',
      };
}

class _SaffronPin extends StatelessWidget {
  const _SaffronPin();
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: GsColors.saffron,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.location_on,
              color: Colors.white, size: 24),
        ),
        Container(
          margin: const EdgeInsets.only(top: 2),
          width: 14,
          height: 5,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: GsColors.ink, size: 22),
        ),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({
    required this.looking,
    required this.address,
    required this.error,
    required this.onConfirm,
  });
  final bool looking;
  final GeocodedAddress? address;
  final String? error;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final canConfirm = !looking && error == null && address != null;
    return Container(
      margin: const EdgeInsets.all(GsSpacing.md),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'DELIVER TO THIS POINT',
            style: TextStyle(
              color: GsColors.ink2,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          if (looking)
            const _ShimmerLine()
          else if (error != null)
            Text(
              error!,
              style: const TextStyle(
                color: GsColors.danger,
                fontSize: GsType.sm,
                fontWeight: FontWeight.w700,
              ),
            )
          else if (address != null) ...[
            Text(
              address!.shortLine,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: GsType.md,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (address!.displayName.isNotEmpty &&
                address!.displayName != address!.shortLine) ...[
              const SizedBox(height: 2),
              Text(
                address!.displayName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.xs,
                  height: 1.4,
                ),
              ),
            ],
          ] else
            const Text(
              'Drag the map to place the pin',
              style: TextStyle(color: GsColors.ink2),
            ),
          const SizedBox(height: GsSpacing.md),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: GsColors.green,
              disabledBackgroundColor: GsColors.ink4,
              minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              textStyle: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w900),
            ),
            onPressed: canConfirm ? onConfirm : null,
            child: Text(
              looking ? 'Looking up address…' : 'Confirm this location',
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerLine extends StatelessWidget {
  const _ShimmerLine();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      decoration: BoxDecoration(
        color: GsColors.canvas3,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
