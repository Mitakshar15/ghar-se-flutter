import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/data/repositories/earnings_repository.dart';
import 'package:gharse_mobile/data/repositories/home_repository.dart';
import 'package:gharse_mobile/data/repositories/maker_orders_repository.dart';
import 'package:gharse_mobile/data/repositories/notifications_repository.dart';
import 'package:gharse_mobile/domain/earnings.dart';
import 'package:gharse_mobile/domain/maker_order.dart';
import 'package:gharse_mobile/features/app_mode/app_mode_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// MakerDashboardScreen — overview of today's queue, this-week earnings,
/// pending payouts, and the nearest festival.
class MakerDashboardScreen extends ConsumerWidget {
  const MakerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inbox = ref.watch(makerInboxProvider);
    final earnings = ref.watch(earningsProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      // The maker dashboard has no AppBar — wrap in SafeArea so the
      // greeting doesn't slide under the Android status bar / battery /
      // network icons. Bottom is owned by the maker shell's nav.
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: GsColors.green,
          onRefresh: () async {
            ref
              ..invalidate(makerInboxProvider)
              ..invalidate(earningsProvider);
            await Future.wait([
              ref.read(makerInboxProvider.future),
              ref.read(earningsProvider.future),
            ]);
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
            const _Greeting(),
            inbox.when(
              loading: () => const SizedBox(
                height: 100,
                child: Center(
                    child: CircularProgressIndicator(color: GsColors.green)),
              ),
              error: (e, _) => Padding(
                padding: const EdgeInsets.all(GsSpacing.lg),
                child: Text('Could not load inbox: $e'),
              ),
              data: (orders) => _TodayQueueCard(orders: orders),
            ),
            earnings.when(
              loading: () => const SizedBox.shrink(),
              error: (e, _) => Padding(
                padding: const EdgeInsets.all(GsSpacing.lg),
                child: Text('Could not load earnings: $e'),
              ),
              data: (e) => Column(
                children: [
                  _StatsGrid(earnings: e),
                  _NextPayoutCard(unsettledInr: e.unsettledInr),
                ],
              ),
            ),
            const _FestivalCard(),
            const _SwitchToBuyerTile(),
          ],
        ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Greeting
// ───────────────────────────────────────────────────────────────────────────

class _Greeting extends ConsumerWidget {
  const _Greeting();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hour = DateTime.now().hour;
    final salutation = hour < 12
        ? 'Good morning'
        : hour < 17
            ? 'Good afternoon'
            : 'Good evening';
    final unread = ref.watch(unreadNotificationsCountProvider);
    return Container(
      color: GsColors.canvas,
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: GsColors.green,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'MAKER MODE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                DateFormat('EEE, d MMM').format(DateTime.now()),
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.sm,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: GsSpacing.sm),
              // Bell — mirrors the buyer Home top-bar pattern so makers
              // never have to hunt for notifications in the More tab.
              _MakerBell(
                unread: unread,
                onTap: () => context.push(GsRoutes.notifications),
              ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Text(
            '$salutation, Sushma',
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Here's what's cooking today.",
            style: TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.sm,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Today's queue card
// ───────────────────────────────────────────────────────────────────────────

class _TodayQueueCard extends StatelessWidget {
  const _TodayQueueCard({required this.orders});
  final List<MakerOrder> orders;

  @override
  Widget build(BuildContext context) {
    final newCount =
        orders.where((o) => o.status == MakerOrderStatus.newOrder).length;
    final preparing = orders
        .where((o) =>
            o.status == MakerOrderStatus.preparing ||
            o.status == MakerOrderStatus.accepted)
        .length;
    final ready =
        orders.where((o) => o.status == MakerOrderStatus.ready).length;
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(GsRadius.lg),
          onTap: () => context.go(GsRoutes.makerOrders),
          child: Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      "Today's queue",
                      style: TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.lg,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      newCount > 0 ? '$newCount NEW' : 'All caught up',
                      style: TextStyle(
                        color: newCount > 0
                            ? GsColors.saffronDark
                            : GsColors.green,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: GsSpacing.sm),
                Row(
                  children: [
                    _QueueStat(
                      count: newCount,
                      label: 'New',
                      tint: GsColors.saffron,
                    ),
                    _Divider(),
                    _QueueStat(
                      count: preparing,
                      label: 'Preparing',
                      tint: GsColors.green,
                    ),
                    _Divider(),
                    _QueueStat(
                      count: ready,
                      label: 'Ready',
                      tint: GsColors.brassDark,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QueueStat extends StatelessWidget {
  const _QueueStat({
    required this.count,
    required this.label,
    required this.tint,
  });
  final int count;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$count',
            style: TextStyle(
              color: tint,
              fontSize: 26,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.xs,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: GsColors.lineSoft,
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.sm),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Stats grid (Today / Week / Month)
// ───────────────────────────────────────────────────────────────────────────

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.earnings});
  final EarningsOverview earnings;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: _StatTile(
              label: 'Today',
              amount: earnings.today.payoutInr,
              sub: '${earnings.today.orderCount} orders',
              accent: GsColors.green,
            ),
          ),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: _StatTile(
              label: 'This week',
              amount: earnings.week.payoutInr,
              sub: '${earnings.week.orderCount} orders',
              accent: GsColors.saffronDark,
            ),
          ),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: _StatTile(
              label: 'This month',
              amount: earnings.month.payoutInr,
              sub: '${earnings.month.orderCount} orders',
              accent: GsColors.brassDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.amount,
    required this.sub,
    required this.accent,
  });
  final String label;
  final int amount;
  final String sub;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: accent,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            formatRupees(amount),
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            style: const TextStyle(
              color: GsColors.ink2,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Next payout card
// ───────────────────────────────────────────────────────────────────────────

class _NextPayoutCard extends StatelessWidget {
  const _NextPayoutCard({required this.unsettledInr});
  final int unsettledInr;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.greenLighter,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.green.withValues(alpha: 0.3)),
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
            alignment: Alignment.center,
            child: const Icon(Icons.account_balance,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Next payout · ${formatRupees(unsettledInr)}',
                  style: const TextStyle(
                    color: GsColors.green,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${payoutWindowProse()} · Canara ••• 4521',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                  ),
                ),
              ],
            ),
          ),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.chevron_right, color: GsColors.green),
              onPressed: () => context.push(GsRoutes.makerEarnings),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Festival card
// ───────────────────────────────────────────────────────────────────────────

class _FestivalCard extends ConsumerWidget {
  const _FestivalCard();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Pull the nearest upcoming festival from the same home-feed bundle
    // the buyer side uses — keeps maker-mode and buyer-mode festival
    // copy in lockstep without touching fixtures directly.
    final feed = ref.watch(homeFeedProvider).value;
    final festival = feed?.heroFestival;
    if (festival == null) return const SizedBox.shrink();
    final days = festival.daysFrom(DateTime.now());

    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [GsColors.saffronLight, Color(0xFFFFE2CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border:
            Border.all(color: GsColors.saffron.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: GsColors.saffron,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child:
                Text(festival.emoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${festival.name} in ${formatDaysAway(days)}',
                  style: const TextStyle(
                    color: GsColors.saffronDark,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Set festival capacity in Calendar so you can take more '
                  'orders without burning out.',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right,
                color: GsColors.saffronDark),
            onPressed: () => context.push(GsRoutes.makerCalendar),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Switch to buyer
// ───────────────────────────────────────────────────────────────────────────

class _SwitchToBuyerTile extends ConsumerWidget {
  const _SwitchToBuyerTile();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, 0),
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

/// _MakerBell — compact notification button used in the dashboard
/// greeting row. Mirrors the buyer Home bell visually so the maker
/// recognises it instantly.
class _MakerBell extends StatelessWidget {
  const _MakerBell({required this.unread, required this.onTap});
  final int unread;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas2,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.md),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const Icon(Icons.notifications_none,
                  color: GsColors.ink, size: 18),
              if (unread > 0)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 4, vertical: 1),
                    constraints: const BoxConstraints(minWidth: 14),
                    decoration: BoxDecoration(
                      color: GsColors.saffron,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: GsColors.canvas2),
                    ),
                    child: Text(
                      unread > 99 ? '99+' : '$unread',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
