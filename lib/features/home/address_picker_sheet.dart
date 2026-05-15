import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/services/location_service.dart';
import 'package:go_router/go_router.dart';

/// Bottom sheet that lets the buyer switch which saved address the app
/// is delivering to. Surfaced by tapping the location pill on Home.
///
/// Use [showAddressPickerSheet] to open it — handles the modal plumbing
/// + safe-area + sheet shape so the call site is one line.
Future<void> showAddressPickerSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: GsColors.canvas,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(GsRadius.xl)),
    ),
    builder: (_) => const SafeArea(
      top: false,
      child: _AddressPickerBody(),
    ),
  );
}

class _AddressPickerBody extends ConsumerStatefulWidget {
  const _AddressPickerBody();

  @override
  ConsumerState<_AddressPickerBody> createState() =>
      _AddressPickerBodyState();
}

class _AddressPickerBodyState extends ConsumerState<_AddressPickerBody> {
  bool _gettingGps = false;

  @override
  Widget build(BuildContext context) {
    final asyncList = ref.watch(addressesProvider);
    final selected = ref.watch(currentAddressProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle so the sheet feels native.
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: GsColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Deliver to',
                  style: TextStyle(
                    color: GsColors.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  unawaited(context.push(GsRoutes.addresses));
                },
                style: TextButton.styleFrom(
                  foregroundColor: GsColors.saffron,
                  textStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w900),
                ),
                child: const Text('MANAGE'),
              ),
            ],
          ),
          const SizedBox(height: GsSpacing.md),
          _ActionTile(
            icon: Icons.near_me,
            iconColor: Colors.white,
            iconBg: GsColors.green,
            title: _gettingGps
                ? 'Finding your location…'
                : 'Use current location',
            sub: 'Read GPS once and save as a new entry',
            onTap: _gettingGps ? null : _useCurrentLocation,
          ),
          const SizedBox(height: 6),
          _ActionTile(
            icon: Icons.map_outlined,
            iconColor: GsColors.green,
            iconBg: GsColors.greenLight,
            title: 'Pick on map',
            sub: 'Drop a pin on your house',
            onTap: () {
              Navigator.of(context).pop();
              unawaited(context.push(GsRoutes.pickOnMap));
            },
          ),
          const SizedBox(height: 6),
          _ActionTile(
            icon: Icons.edit_outlined,
            iconColor: GsColors.green,
            iconBg: GsColors.greenLight,
            title: 'Add address manually',
            sub: "We'll look up the pin from what you type",
            onTap: () {
              Navigator.of(context).pop();
              unawaited(context.push(GsRoutes.addAddress));
            },
          ),
          const SizedBox(height: GsSpacing.md),
          asyncList.when(
            loading: () => const _SectionTitle(label: 'Saved addresses'),
            error: (e, _) => Text(
              'Could not load saved addresses: $e',
              style: const TextStyle(color: GsColors.danger),
            ),
            data: (list) {
              if (list.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionTitle(label: 'Saved addresses'),
                  for (final a in list)
                    _SavedRow(
                      address: a,
                      selected: selected?.id == a.id,
                      onTap: () {
                        ref
                            .read(selectedAddressIdProvider.notifier)
                            .select(a.id);
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: GsSpacing.sm),
        ],
      ),
    );
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _gettingGps = true);
    final svc = ref.read(locationServiceProvider);
    try {
      final perm = await svc.requestPermission();
      if (perm != LocationPermissionResult.granted) {
        if (!mounted) return;
        setState(() => _gettingGps = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_explainPerm(perm))),
        );
        return;
      }
      final pos = await svc.getCurrentLatLng();
      final addr = await svc
          .reverseGeocode(pos)
          .timeout(const Duration(seconds: 8));
      final saved = await ref.read(addressRepositoryProvider).upsert(
            Address(
              id: '',
              label: 'Current location',
              line1: [addr.houseNumber, addr.road]
                  .where((s) => s.isNotEmpty)
                  .join(' '),
              line2: addr.suburb,
              city: addr.city.isEmpty ? 'Sirsi' : addr.city,
              pin: addr.pin,
              lat: addr.latLng.latitude,
              lng: addr.latLng.longitude,
            ),
          );
      ref
        ..invalidate(addressesProvider)
        ..read(selectedAddressIdProvider.notifier).select(saved.id);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _gettingGps = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not get your location: $e')),
      );
    }
  }

  String _explainPerm(LocationPermissionResult perm) => switch (perm) {
        LocationPermissionResult.serviceDisabled =>
          'Phone GPS is off. Turn it on in Settings, then retry.',
        LocationPermissionResult.deniedForever =>
          'Location blocked. Enable from Settings → Apps → Ghar Se.',
        LocationPermissionResult.denied =>
          'Location permission denied.',
        LocationPermissionResult.granted => '',
      };
}

// ───────────────────────────────────────────────────────────────────────────
// Pieces
// ───────────────────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: GsSpacing.sm),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          color: GsColors.ink2,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.sub,
    required this.onTap,
  });
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String sub;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(GsSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                alignment: Alignment.center,
                child: onTap == null
                    ? const Padding(
                        padding: EdgeInsets.all(10),
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: GsSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.md,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sub,
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: GsColors.ink3),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedRow extends StatelessWidget {
  const _SavedRow({
    required this.address,
    required this.selected,
    required this.onTap,
  });
  final Address address;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final icon = switch (address.iconName) {
      'home' => Icons.home_outlined,
      'heart' => Icons.favorite_border,
      'work' => Icons.work_outline,
      _ => Icons.place_outlined,
    };
    return Material(
      color: selected ? GsColors.greenLighter : GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 3),
          padding: const EdgeInsets.all(GsSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(
              color: selected ? GsColors.green : GsColors.line,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: selected ? GsColors.green : GsColors.canvas2,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  size: 20,
                  color: selected ? Colors.white : GsColors.ink,
                ),
              ),
              const SizedBox(width: GsSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      address.label.isEmpty
                          ? 'Pinned location'
                          : address.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: selected ? GsColors.green : GsColors.ink,
                        fontSize: GsType.md,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      address.oneLine,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle, color: GsColors.green),
            ],
          ),
        ),
      ),
    );
  }
}
