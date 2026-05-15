import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/providers/infrastructure.dart';
import 'package:gharse_mobile/domain/ports/connectivity.dart';

/// OfflineBanner — slim "You're offline" strip that animates in when
/// connectivity drops.
///
/// Wrap the body of `MaterialApp.router` in `OfflineBanner.wrap(...)`
/// once and it appears app-wide. Doesn't interfere with the keyboard,
/// SafeAreas, or scrolling — it's stacked above the body via `Column`.
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  /// Helper to wrap a child so the banner sits above it without
  /// callers needing to fiddle with Stack/Column themselves.
  static Widget wrap(Widget child) {
    return Column(
      children: [
        const OfflineBanner(),
        Expanded(child: child),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(connectivityStatusProvider).value;
    final offline = status == ConnectivityStatus.offline;

    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      child: offline ? const _OfflineStrip() : const SizedBox(width: double.infinity),
    );
  }
}

class _OfflineStrip extends StatelessWidget {
  const _OfflineStrip();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        width: double.infinity,
        color: GsColors.ink,
        padding: const EdgeInsets.symmetric(
            horizontal: GsSpacing.lg, vertical: 6),
        child: const Row(
          children: [
            Icon(Icons.wifi_off, color: Colors.white, size: 16),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                "You're offline · cached data may be stale",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
