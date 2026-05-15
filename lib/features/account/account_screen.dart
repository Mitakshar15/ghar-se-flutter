import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/features/app_mode/app_mode_controller.dart';
import 'package:gharse_mobile/features/auth/auth_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// AccountScreen — buyer's account hub. Profile header, Plus promo,
/// grouped nav rows, "Become a maker" affordance, sign-out.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Account',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: GsColors.ink),
            onPressed: () => context.push(GsRoutes.notifications),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: GsSpacing.sm, bottom: 32),
        children: [
          const _ProfileHeader(),
          const _PlusPromo(),
          const _SectionHeader('Activity'),
          _NavRow(
            icon: Icons.receipt_long_outlined,
            label: 'My orders',
            sub: 'Active deliveries, past orders, ratings',
            onTap: () => context.go(GsRoutes.orders),
          ),
          _NavRow(
            icon: Icons.account_balance_wallet_outlined,
            label: 'Wallet',
            sub: 'Credits and refunds',
            onTap: () => context.push(GsRoutes.wallet),
          ),
          Consumer(
            builder: (context, ref, _) {
              final count = ref.watch(addressesProvider).value?.length ?? 0;
              return _NavRow(
                icon: Icons.place_outlined,
                label: 'Saved addresses',
                sub: count == 0 ? 'None yet' : '$count saved',
                onTap: () => context.push(GsRoutes.addresses),
              );
            },
          ),
          const _SectionHeader('Membership'),
          _NavRow(
            icon: Icons.star_outline,
            label: 'Ghar Se Plus',
            sub: '${formatRupees(BusinessTerms.plusYearlyInr)} / year',
            tag: 'NEW',
            tagColor: GsColors.brassDark,
            onTap: () => context.push(GsRoutes.plus),
          ),
          _NavRow(
            icon: Icons.card_giftcard_outlined,
            label: 'Refer & earn',
            sub: 'Get ${formatRupees(100)} for every friend who orders',
            onTap: () => context.push(GsRoutes.refer),
          ),
          const _SectionHeader('Maker mode'),
          const _MakerModeCard(),
          const _SectionHeader('Help & info'),
          _NavRow(
            icon: Icons.help_outline,
            label: 'Help centre',
            sub: 'FAQs, support, refund policy',
            onTap: () => context.push(GsRoutes.help),
          ),
          _NavRow(
            icon: Icons.menu_book_outlined,
            label: 'Our story',
            sub: 'Why we built Ghar Se',
            onTap: () => context.push(GsRoutes.ourStory),
          ),
          _NavRow(
            icon: Icons.settings_outlined,
            label: 'Settings',
            sub: 'Language, audio assist, notifications',
            onTap: () {},
          ),
          const SizedBox(height: GsSpacing.lg),
          const _SignOutTile(),
          const SizedBox(height: GsSpacing.lg),
          const Center(
            child: Text(
              'Ghar Se v1.0 · Made in Sirsi',
              style: TextStyle(
                color: GsColors.ink3,
                fontSize: GsType.xs,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Profile header
// ───────────────────────────────────────────────────────────────────────────

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider).value;
    final name = switch (auth) {
      AuthAuthenticated(:final maker) => maker.owner,
      _ => 'Guest',
    };
    final phone = switch (auth) {
      AuthAuthenticated(:final maker) => maker.phone,
      _ => '',
    };
    final initials = _initials(name);
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.lg),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: GsColors.greenLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: const TextStyle(
                color: GsColors.green,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (phone.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    phone,
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.sm,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            style: IconButton.styleFrom(
              foregroundColor: GsColors.ink2,
              shape: const CircleBorder(
                side: BorderSide(color: GsColors.line, width: 1.5),
              ),
            ),
            icon: const Icon(Icons.edit_outlined, size: 18),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.split(' ').where((s) => s.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts.last[0]).toUpperCase();
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Plus promo
// ───────────────────────────────────────────────────────────────────────────

class _PlusPromo extends StatelessWidget {
  const _PlusPromo();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [GsColors.brassLight, GsColors.cream],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.brass.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: GsColors.brassDark,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child:
                const Icon(Icons.star, color: Colors.white, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Join Ghar Se Plus',
                  style: TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Free delivery + early festival access · ₹199/yr',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                  ),
                ),
              ],
            ),
          ),
          Builder(
            builder: (context) => FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.brassDark,
                minimumSize: const Size(96, 40),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                textStyle: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w900),
              ),
              onPressed: () => context.push(GsRoutes.plus),
              child: const Text('JOIN'),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Section header
// ───────────────────────────────────────────────────────────────────────────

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

// ───────────────────────────────────────────────────────────────────────────
// Nav row
// ───────────────────────────────────────────────────────────────────────────

class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.icon,
    required this.label,
    required this.sub,
    required this.onTap,
    this.tag,
    this.tagColor,
  });
  final IconData icon;
  final String label;
  final String sub;
  final VoidCallback onTap;
  final String? tag;
  final Color? tagColor;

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
                      Row(
                        children: [
                          Text(
                            label,
                            style: const TextStyle(
                              color: GsColors.ink,
                              fontSize: GsType.md,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          if (tag != null) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: (tagColor ?? GsColors.saffronDark)
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                tag!,
                                style: TextStyle(
                                  color:
                                      tagColor ?? GsColors.saffronDark,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sub,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

// ───────────────────────────────────────────────────────────────────────────
// Maker mode card
// ───────────────────────────────────────────────────────────────────────────

class _MakerModeCard extends ConsumerWidget {
  const _MakerModeCard();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: GsSpacing.lg, vertical: 3),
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
            child:
                const Icon(Icons.store, color: Colors.white, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sell your home-made food',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '8% commission · Free FSSAI · Daily payouts',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: GsType.xs,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: GsColors.green,
              minimumSize: const Size(96, 40),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              textStyle: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w900),
            ),
            onPressed: () {
              ref.read(appModeProvider.notifier).becomeMaker();
              context.go(GsRoutes.makerDashboard);
            },
            child: const Text('START'),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sign-out tile
// ───────────────────────────────────────────────────────────────────────────

class _SignOutTile extends ConsumerWidget {
  const _SignOutTile();

  Future<void> _confirm(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text(
          'You will need to enter your phone number and verify the OTP '
          'again to come back in.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Stay'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: GsColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
    if (ok ?? false) {
      await ref.read(authControllerProvider.notifier).signOut();
      // The router redirect guard will push the user to /login as soon
      // as the AuthState flips. No manual navigation needed here.
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: GsColors.danger,
          side: const BorderSide(color: GsColors.dangerLight, width: 1.5),
          minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GsRadius.md),
          ),
          textStyle:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
        ),
        icon: const Icon(Icons.logout, size: 18),
        label: const Text('Sign out'),
        onPressed: () => _confirm(context, ref),
      ),
    );
  }
}
