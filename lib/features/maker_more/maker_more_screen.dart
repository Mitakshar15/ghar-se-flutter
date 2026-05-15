import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/features/app_mode/app_mode_controller.dart';
import 'package:go_router/go_router.dart';

/// MakerMoreScreen — secondary maker nav: Earnings, Reviews, Profile,
/// Help + Switch-to-buyer.
class MakerMoreScreen extends ConsumerWidget {
  const MakerMoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'More',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: GsSpacing.sm, bottom: 32),
        children: [
          const _ModeBanner(),
          const _SectionHeader('Your business'),
          _Row(
            icon: Icons.payments_outlined,
            label: 'Earnings & payouts',
            sub: 'Daily totals, commission, bank settlements',
            onTap: () => context.push(GsRoutes.makerEarnings),
          ),
          _Row(
            icon: Icons.star_outline,
            label: 'Reviews',
            sub: 'What your customers are saying',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Maker-side reviews screen lands in Phase 6b.',
                  ),
                ),
              );
            },
          ),
          _Row(
            icon: Icons.person_outline,
            label: 'Maker profile',
            // Maker-side editor (bio/specialities/compliance). Use the
            // "PREVIEW" link inside that screen to see the buyer-facing
            // /makers/:id view.
            sub: 'Bio, gallery, specialities — what buyers see',
            onTap: () => context.push(GsRoutes.makerProfile),
          ),
          const _SectionHeader('Support'),
          _Row(
            icon: Icons.help_outline,
            label: 'Help & guides',
            sub: 'FSSAI, payouts, refund policy',
            onTap: () => context.push(GsRoutes.help),
          ),
          _Row(
            icon: Icons.notifications_none,
            label: 'Notifications',
            sub: 'Order pings, payout updates',
            onTap: () => context.push(GsRoutes.notifications),
          ),
          const SizedBox(height: GsSpacing.lg),
          _SwitchToBuyer(),
        ],
      ),
    );
  }
}

class _ModeBanner extends StatelessWidget {
  const _ModeBanner();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.green,
        borderRadius: BorderRadius.circular(GsRadius.lg),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.store, color: Colors.white, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sushma's Kitchen",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Verified maker · FSSAI ••• 2345 · A+ hygiene',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: GsType.xs,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, 6),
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

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    required this.sub,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: GsSpacing.lg, vertical: 3),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.md),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(GsRadius.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(GsRadius.md),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: GsSpacing.md, vertical: GsSpacing.sm),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: GsColors.greenLight,
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  alignment: Alignment.center,
                  child:
                      Icon(icon, color: GsColors.green, size: 20),
                ),
                const SizedBox(width: GsSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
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
      ),
    );
  }
}

class _SwitchToBuyer extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: GsColors.green,
          side: const BorderSide(color: GsColors.green, width: 1.5),
          minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GsRadius.md),
          ),
          textStyle:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
        ),
        icon: const Icon(Icons.swap_horiz, size: 18),
        label: const Text('Switch to buyer mode'),
        onPressed: () {
          ref.read(appModeProvider.notifier).backToBuyer();
          context.go(GsRoutes.home);
        },
      ),
    );
  }
}
