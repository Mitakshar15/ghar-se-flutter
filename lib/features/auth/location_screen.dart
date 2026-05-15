import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/services/location_service.dart';
import 'package:gharse_mobile/widgets/map/gs_map_preview.dart';
import 'package:go_router/go_router.dart';

/// Location picker — final step in the auth flow. "Where do we deliver to?"
///
/// Three paths to land on /home with a saved address:
///   - **Use current location** → permission request → GPS → reverse-geocode
///     → save → home.
///   - **Pick on map** → fullscreen map picker → drop pin → save → home.
///   - **Type address manually** → editor → save → home.
class LocationScreen extends ConsumerStatefulWidget {
  const LocationScreen({super.key});

  @override
  ConsumerState<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends ConsumerState<LocationScreen> {
  bool _resolving = false;
  String? _resolveError;

  void _goHome() => context.go(GsRoutes.home);

  Future<void> _useCurrentLocation() async {
    if (_resolving) return;
    setState(() {
      _resolving = true;
      _resolveError = null;
    });

    final svc = ref.read(locationServiceProvider);

    try {
      final perm = await svc.requestPermission();
      if (perm != LocationPermissionResult.granted) {
        if (!mounted) return;
        setState(() {
          _resolving = false;
          _resolveError = _explainPerm(perm);
        });
        return;
      }
      final pos = await svc.getCurrentLatLng();
      final addr = await svc.reverseGeocode(pos);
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
      ref.invalidate(addressesProvider);
      if (!mounted) return;
      // Surface a confirmation toast so the user knows something landed
      // — Sirsi networks are slow, the user just gave a permission, they
      // deserve a "yes it worked" beat.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: GsColors.green,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Saved · ${saved.line1.isEmpty ? addr.displayName : saved.line1}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      _goHome();
    } on LocationServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _resolving = false;
        _resolveError = e.message;
      });
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _resolving = false;
        _resolveError = 'Could not get your location: $e';
      });
    }
  }

  String _explainPerm(LocationPermissionResult perm) => switch (perm) {
        LocationPermissionResult.serviceDisabled =>
          'Phone GPS is off. Turn it on in your phone settings, then try again.',
        LocationPermissionResult.deniedForever =>
          'Location access blocked for Ghar Se. Open Android Settings → Apps → '
              'Ghar Se → Permissions → Location to enable it. Or pick on map.',
        LocationPermissionResult.denied =>
          'We need location permission to find makers near you. '
              'Try again or pick a location on the map.',
        LocationPermissionResult.granted => '',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: GsColors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: GsSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _BackChip(onPressed: () => context.go(GsRoutes.otp)),
                  TextButton(
                    onPressed: _goHome,
                    style: TextButton.styleFrom(
                      foregroundColor: GsColors.ink,
                      textStyle: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w800),
                    ),
                    child: const Text('Skip'),
                  ),
                ],
              ),
              const SizedBox(height: GsSpacing.xl),
              Text(
                'Where do we\ndeliver to?',
                style: theme.textTheme.displayMedium
                    ?.copyWith(fontSize: 30, height: 1.1),
              ),
              const SizedBox(height: GsSpacing.sm),
              Text(
                'So we can show makers near you',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: GsColors.ink2),
              ),
              const SizedBox(height: GsSpacing.lg),

              // Map preview — tap launches the full-screen picker so the
              // user can actually use it. Saffron pin sits at Sirsi by
              // default.
              GestureDetector(
                onTap: () => context.push(GsRoutes.pickOnMap),
                child: const GsMapPreview(
                  height: 180,
                  interactive: false,
                ),
              ),
              const SizedBox(height: GsSpacing.md),

              // Use current location — primary green CTA, doubles as the
              // permission prompt entry point.
              _UseCurrentLocationCard(
                resolving: _resolving,
                onTap: _useCurrentLocation,
              ),
              if (_resolveError != null) ...[
                const SizedBox(height: GsSpacing.sm),
                _ErrorCard(message: _resolveError!),
              ],
              const SizedBox(height: GsSpacing.sm),

              // Pick on map — secondary outlined option.
              _SecondaryCard(
                icon: Icons.map_outlined,
                title: 'Pick location on map',
                sub: 'Drag the pin where you want delivery',
                onTap: () => context.push(GsRoutes.pickOnMap),
              ),
              const SizedBox(height: GsSpacing.sm),

              // Type address manually — text-only fallback.
              _SecondaryCard(
                icon: Icons.edit_outlined,
                title: 'Type address manually',
                sub: "We'll find your pin from what you type",
                onTap: () => context.push(GsRoutes.addAddress),
              ),
              const SizedBox(height: GsSpacing.xl),

              Consumer(
                builder: (context, ref, _) {
                  final saved =
                      ref.watch(addressesProvider).value ?? const [];
                  if (saved.isEmpty) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'RECENT',
                        style: TextStyle(
                          color: GsColors.ink2,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: GsSpacing.sm),
                      for (final addr in saved)
                        _SavedAddressRow(
                          address: addr,
                          onTap: () {
                            ref
                                .read(selectedAddressIdProvider.notifier)
                                .select(addr.id);
                            _goHome();
                          },
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sub-widgets
// ───────────────────────────────────────────────────────────────────────────

class _BackChip extends StatelessWidget {
  const _BackChip({required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas2,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 44,
          height: 44,
          child: Icon(Icons.arrow_back, color: GsColors.ink, size: 20),
        ),
      ),
    );
  }
}

class _UseCurrentLocationCard extends StatelessWidget {
  const _UseCurrentLocationCard({
    required this.resolving,
    required this.onTap,
  });
  final bool resolving;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: resolving ? null : onTap,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: Container(
        padding: const EdgeInsets.all(GsSpacing.md),
        decoration: BoxDecoration(
          color: GsColors.greenLighter,
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(color: GsColors.green, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: GsColors.green,
                shape: BoxShape.circle,
              ),
              child: resolving
                  ? const Padding(
                      padding: EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : const Icon(Icons.near_me,
                      color: Colors.white, size: 22),
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resolving
                        ? 'Finding your location…'
                        : 'Use current location',
                    style: const TextStyle(
                      color: GsColors.green,
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    resolving
                        ? 'GPS + address lookup'
                        : 'Enable GPS for accurate delivery',
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: GsColors.green),
          ],
        ),
      ),
    );
  }
}

class _SecondaryCard extends StatelessWidget {
  const _SecondaryCard({
    required this.icon,
    required this.title,
    required this.sub,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: Container(
        padding: const EdgeInsets.all(GsSpacing.md),
        decoration: BoxDecoration(
          color: GsColors.canvas,
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(color: GsColors.line, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: GsColors.canvas2,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              child: Icon(icon, color: GsColors.ink, size: 20),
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
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sub,
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: GsColors.ink3),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.dangerLight,
        borderRadius: BorderRadius.circular(GsRadius.md),
        border: Border.all(color: GsColors.danger.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline,
              color: GsColors.danger, size: 18),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: GsColors.danger,
                fontSize: GsType.xs,
                fontWeight: FontWeight.w800,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedAddressRow extends StatelessWidget {
  const _SavedAddressRow({required this.address, required this.onTap});
  final Address address;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = switch (address.iconName) {
      'home' => Icons.home_outlined,
      'heart' => Icons.favorite_border,
      'work' => Icons.work_outline,
      _ => Icons.place_outlined,
    };
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: GsSpacing.md),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: GsColors.canvas2,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              child: Icon(icon, color: GsColors.ink, size: 20),
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.label.isEmpty ? 'Pinned location' : address.label,
                    style: const TextStyle(
                      color: GsColors.ink,
                      fontSize: 14,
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
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: GsColors.ink3),
          ],
        ),
      ),
    );
  }
}
