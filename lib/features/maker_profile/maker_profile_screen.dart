import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/maker_repository.dart';
import 'package:gharse_mobile/data/repositories/menu_repository.dart';
import 'package:gharse_mobile/domain/maker_profile.dart';
import 'package:go_router/go_router.dart';

/// MakerProfileScreen — **maker-side** profile management.
///
/// This is what Sushma sees when she taps "Maker profile" from the More
/// tab. Distinct from `/makers/:id` (the buyer-facing read-only view).
/// Editable bio, specialities, FSSAI/hygiene/bank read-outs, plus quick
/// links to Menu, Capacity, and the public preview.
class MakerProfileScreen extends ConsumerWidget {
  const MakerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(makerProvider(sushmaMakerId));
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.makerMore),
        ),
        title: const Text(
          'Your profile',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                context.push(GsRoutes.makerDetail(sushmaMakerId)),
            style: TextButton.styleFrom(
              foregroundColor: GsColors.saffron,
              textStyle:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            ),
            child: const Text('PREVIEW'),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: profile.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: GsColors.green),
        ),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (p) => ListView(
          padding: const EdgeInsets.only(bottom: 32),
          children: [
            _BannerCard(profile: p),
            _BioCard(profile: p),
            _SpecialitiesCard(profile: p),
            _ComplianceCard(profile: p),
            _CapacityCard(profile: p),
            const _QuickActionsCard(),
            const _DangerZone(),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Banner — name + emoji on swatch + verified pill + edit photo CTA
// ───────────────────────────────────────────────────────────────────────────

class _BannerCard extends StatelessWidget {
  const _BannerCard({required this.profile});
  final MakerProfile profile;
  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${profile.bannerHex}', radix: 16));
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: swatch,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(GsRadius.lg),
              ),
            ),
            alignment: Alignment.center,
            child:
                Text(profile.bannerEmoji, style: const TextStyle(fontSize: 64)),
          ),
          Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        profile.name,
                        style: const TextStyle(
                          color: GsColors.ink,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    if (profile.verified) ...[
                      const Icon(Icons.verified,
                          color: GsColors.green, size: 18),
                      const SizedBox(width: 4),
                      const Text(
                        'VERIFIED',
                        style: TextStyle(
                          color: GsColors.green,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${profile.owner} · ${profile.yearsActive} years in '
                  '${profile.locality}',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: GsSpacing.sm),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: GsColors.ink,
                    side: const BorderSide(color: GsColors.line, width: 1.5),
                    minimumSize: const Size.fromHeight(40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(GsRadius.md),
                    ),
                    textStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w900),
                  ),
                  icon: const Icon(Icons.image_outlined, size: 16),
                  label: const Text('Change banner photo'),
                  onPressed: () => _comingSoon(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Bio card
// ───────────────────────────────────────────────────────────────────────────

class _BioCard extends StatelessWidget {
  const _BioCard({required this.profile});
  final MakerProfile profile;
  @override
  Widget build(BuildContext context) {
    return _Card(
      label: 'Your story',
      action: 'EDIT',
      onAction: () => _editBio(context, profile),
      child: Text(
        profile.bio,
        style: const TextStyle(
          color: GsColors.ink,
          fontSize: GsType.sm,
          height: 1.5,
        ),
      ),
    );
  }
}

Future<void> _editBio(BuildContext context, MakerProfile profile) async {
  final controller = TextEditingController(text: profile.bio);
  final updated = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: GsColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(GsRadius.xl)),
    ),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(
        left: GsSpacing.lg,
        right: GsSpacing.lg,
        top: GsSpacing.lg,
        bottom: MediaQuery.of(ctx).viewInsets.bottom + GsSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your story',
            style: TextStyle(
              color: GsColors.ink,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Buyers read this when they tap into your kitchen.',
            style: TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.xs,
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          TextField(
            controller: controller,
            minLines: 4,
            maxLines: 8,
            maxLength: 400,
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: GsType.md,
              height: 1.5,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: GsColors.canvas2,
              contentPadding: const EdgeInsets.all(GsSpacing.md),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide:
                    const BorderSide(color: GsColors.line, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide:
                    const BorderSide(color: GsColors.line, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide: const BorderSide(color: GsColors.green, width: 2),
              ),
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: GsColors.green,
              minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              textStyle:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
            ),
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    ),
  );
  if (updated == null || !context.mounted) return;
  // Real backend will accept the update via /api/v1/maker/profile and
  // we'll invalidate the provider. Mock-side it stays in-memory.
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: GsColors.green,
      content: Text(
        'Saved. Backend persistence lands in Phase 7.',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
      ),
    ),
  );
}

// ───────────────────────────────────────────────────────────────────────────
// Specialities (read-only display + edit affordance)
// ───────────────────────────────────────────────────────────────────────────

class _SpecialitiesCard extends StatelessWidget {
  const _SpecialitiesCard({required this.profile});
  final MakerProfile profile;
  @override
  Widget build(BuildContext context) {
    return _Card(
      label: 'Specialities',
      action: 'EDIT',
      onAction: () => _comingSoon(context),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final s in profile.specialities)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: GsColors.greenLight,
                borderRadius: BorderRadius.circular(GsRadius.xl),
              ),
              child: Text(
                s,
                style: const TextStyle(
                  color: GsColors.green,
                  fontSize: GsType.xs,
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
// Compliance — FSSAI + hygiene + bank
// ───────────────────────────────────────────────────────────────────────────

class _ComplianceCard extends StatelessWidget {
  const _ComplianceCard({required this.profile});
  final MakerProfile profile;
  @override
  Widget build(BuildContext context) {
    return _Card(
      label: 'Compliance & payouts',
      child: Column(
        children: [
          _Row(
            icon: Icons.shield,
            label: 'Hygiene grade',
            value: profile.hygieneGrade,
          ),
          const _Sep(),
          _Row(
            icon: Icons.badge_outlined,
            label: 'FSSAI license',
            value: profile.fssaiNumber,
            mono: true,
          ),
          const _Sep(),
          const _Row(
            icon: Icons.account_balance,
            label: 'Payout account',
            value: 'Canara Bank ••• 4521',
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    required this.value,
    this.mono = false,
  });
  final IconData icon;
  final String label;
  final String value;
  final bool mono;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: GsColors.greenLight,
              borderRadius: BorderRadius.circular(GsRadius.sm),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 16, color: GsColors.green),
          ),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w800,
                    fontFamily: mono ? 'monospace' : null,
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

class _Sep extends StatelessWidget {
  const _Sep();
  @override
  Widget build(BuildContext context) =>
      const Divider(color: GsColors.lineSoft, height: 1);
}

// ───────────────────────────────────────────────────────────────────────────
// Capacity summary
// ───────────────────────────────────────────────────────────────────────────

class _CapacityCard extends StatelessWidget {
  const _CapacityCard({required this.profile});
  final MakerProfile profile;
  @override
  Widget build(BuildContext context) {
    return _Card(
      label: 'Operating defaults',
      action: 'OPEN CALENDAR',
      onAction: () => context.go(GsRoutes.makerCalendar),
      child: Row(
        children: [
          Expanded(
            child: _StatTile(
              label: 'Lead time',
              value: '${profile.leadTimeDays} day${profile.leadTimeDays == 1 ? '' : 's'}',
            ),
          ),
          Container(
              width: 1, height: 38, color: GsColors.lineSoft),
          Expanded(
            child: _StatTile(
              label: 'Monthly capacity',
              value: '${profile.monthlyCapacity}',
            ),
          ),
          Container(
              width: 1, height: 38, color: GsColors.lineSoft),
          Expanded(
            child: _StatTile(
              label: 'Custom orders',
              value: profile.acceptsCustomOrders ? 'Yes' : 'No',
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            height: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: GsColors.ink2,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Quick actions: manage menu, manage calendar, view payouts
// ───────────────────────────────────────────────────────────────────────────

class _QuickActionsCard extends StatelessWidget {
  const _QuickActionsCard();
  @override
  Widget build(BuildContext context) {
    return _Card(
      label: 'Manage',
      child: Column(
        children: [
          _ActionRow(
            icon: Icons.restaurant_menu_outlined,
            label: 'Menu',
            sub: 'Add items, pause, change prices',
            onTap: () => context.go(GsRoutes.makerMenu),
          ),
          const _Sep(),
          _ActionRow(
            icon: Icons.calendar_today_outlined,
            label: 'Capacity calendar',
            sub: 'Festival days, off-days, daily caps',
            onTap: () => context.go(GsRoutes.makerCalendar),
          ),
          const _Sep(),
          _ActionRow(
            icon: Icons.payments_outlined,
            label: 'Earnings & payouts',
            sub: 'Settlements, commission breakdown',
            onTap: () => context.push(GsRoutes.makerEarnings),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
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
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: GsColors.green, size: 22),
            const SizedBox(width: GsSpacing.sm),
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
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Danger zone — pause kitchen / delete account
// ───────────────────────────────────────────────────────────────────────────

class _DangerZone extends StatelessWidget {
  const _DangerZone();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(GsSpacing.lg, GsSpacing.md, GsSpacing.lg, 0),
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
        icon: const Icon(Icons.pause_circle_outline, size: 18),
        label: const Text('Pause my kitchen temporarily'),
        onPressed: () => _comingSoon(context),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Card shell
// ───────────────────────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  const _Card({
    required this.label,
    required this.child,
    this.action,
    this.onAction,
  });
  final String label;
  final String? action;
  final VoidCallback? onAction;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              if (action != null)
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: GsColors.saffron,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(40, 32),
                    textStyle: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.w900),
                  ),
                  child: Text(action!),
                ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          child,
        ],
      ),
    );
  }
}

void _comingSoon(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Editor sheet lands in the next maker-tools pass.',
      ),
    ),
  );
}
