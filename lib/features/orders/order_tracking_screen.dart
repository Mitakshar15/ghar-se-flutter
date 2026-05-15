import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/order_repository.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/order.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// OrderTrackingScreen — vertical status timeline + items + Suraksha state.
///
/// Critical privacy rule (CLAUDE.md): the buyer can chat with the maker
/// from here. There is NO Call button — phone numbers stay private on
/// both sides.
class OrderTrackingScreen extends ConsumerWidget {
  const OrderTrackingScreen({required this.id, super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(orderProvider(id));

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          // Order-success → tracking uses `context.go` (replaces stack),
          // so pop is a no-op. Fall back to the Orders tab.
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.orders),
        ),
        title: const Text(
          'Track order',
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
      body: order.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: GsColors.green),
        ),
        error: (e, _) => Center(child: Text('Could not load order: $e')),
        data: (data) => ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            _OrderHeader(order: data),
            _StatusTimeline(status: data.status),
            _EscrowCard(order: data),
            _ItemsCard(lines: data.lines),
            _AddressCard(order: data),
            _TotalsCard(order: data),
            _ActionRow(order: data),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Header
// ───────────────────────────────────────────────────────────────────────────

class _OrderHeader extends StatelessWidget {
  const _OrderHeader({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    final eta = DateFormat('EEE, d MMM · h:mm a').format(order.etaDate);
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
                  color: order.status.isDelivered
                      ? GsColors.veg.withValues(alpha: 0.15)
                      : GsColors.saffronLight,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  order.status.label.toUpperCase(),
                  style: TextStyle(
                    color: order.status.isDelivered
                        ? GsColors.veg
                        : GsColors.saffronDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                order.id,
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.sm,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Text(
            order.status.isDelivered
                ? 'Delivered ${DateFormat('d MMM, h:mm a').format(order.deliveredAt ?? order.etaDate)}'
                : 'Arriving by $eta',
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'From ${order.makerName}',
            style: const TextStyle(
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
// Status timeline
// ───────────────────────────────────────────────────────────────────────────

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({required this.status});
  final OrderStatus status;

  static const _steps = <(OrderStatus, String, IconData)>[
    (OrderStatus.placed, 'Order placed', Icons.check_circle_outline),
    (OrderStatus.confirmed, 'Confirmed by maker', Icons.thumb_up_alt_outlined),
    (OrderStatus.preparing, 'Cooking now', Icons.restaurant_outlined),
    (
      OrderStatus.outForDelivery,
      'Out for delivery',
      Icons.directions_bike_outlined,
    ),
    (OrderStatus.delivered, 'Delivered', Icons.home_outlined),
  ];

  int get _stepIndex => switch (status) {
        OrderStatus.placed => 0,
        OrderStatus.confirmed => 1,
        OrderStatus.preparing => 2,
        OrderStatus.outForDelivery => 3,
        OrderStatus.delivered => 4,
        OrderStatus.cancelled => -1,
        OrderStatus.refunded => -1,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < _steps.length; i++)
            _StepRow(
              icon: _steps[i].$3,
              label: _steps[i].$2,
              isDone: _stepIndex >= i,
              isCurrent: _stepIndex == i,
              isFirst: i == 0,
              isLast: i == _steps.length - 1,
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.icon,
    required this.label,
    required this.isDone,
    required this.isCurrent,
    required this.isFirst,
    required this.isLast,
  });
  final IconData icon;
  final String label;
  final bool isDone;
  final bool isCurrent;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: 2,
                    color: isFirst
                        ? Colors.transparent
                        : (isDone ? GsColors.green : GsColors.line),
                  ),
                ),
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isDone ? GsColors.green : GsColors.canvas,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone ? GsColors.green : GsColors.line,
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    size: 14,
                    color: isDone ? Colors.white : GsColors.ink3,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast
                        ? Colors.transparent
                        : (isDone && !isCurrent
                            ? GsColors.green
                            : GsColors.line),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: isDone ? GsColors.ink : GsColors.ink2,
                      fontSize: GsType.sm,
                      fontWeight:
                          isCurrent ? FontWeight.w900 : FontWeight.w700,
                    ),
                  ),
                  if (isCurrent) ...[
                    const SizedBox(height: 2),
                    const Text(
                      'In progress',
                      style: TextStyle(
                        color: GsColors.saffronDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Escrow card
// ───────────────────────────────────────────────────────────────────────────

class _EscrowCard extends StatelessWidget {
  const _EscrowCard({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    final color = switch (order.escrow) {
      EscrowState.held => GsColors.green,
      EscrowState.releasedToMaker => GsColors.veg,
      EscrowState.refundedToBuyer => GsColors.saffron,
    };
    final bg = switch (order.escrow) {
      EscrowState.held => GsColors.greenLighter,
      EscrowState.releasedToMaker => GsColors.greenLight,
      EscrowState.refundedToBuyer => GsColors.saffronLight,
    };
    final sub = switch (order.escrow) {
      EscrowState.held =>
        'Maker is paid only after you confirm delivery. 24-hour refund window if anything is wrong.',
      EscrowState.releasedToMaker =>
        'Order delivered. Payment released to the maker.',
      EscrowState.refundedToBuyer => 'Refund processed back to your account.',
    };
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.shield, color: color, size: 22),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.escrow.label,
                  style: TextStyle(
                    color: color,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    height: 1.4,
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

// ───────────────────────────────────────────────────────────────────────────
// Items card
// ───────────────────────────────────────────────────────────────────────────

class _ItemsCard extends StatelessWidget {
  const _ItemsCard({required this.lines});
  final List<CartLine> lines;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(
                GsSpacing.md, GsSpacing.md, GsSpacing.md, GsSpacing.sm),
            child: Text(
              'Items',
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
          ),
          for (final l in lines) _LineRow(line: l),
          const SizedBox(height: GsSpacing.sm),
        ],
      ),
    );
  }
}

class _LineRow extends StatelessWidget {
  const _LineRow({required this.line});
  final CartLine line;
  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${line.swatchHex}', radix: 16));
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: GsSpacing.md, vertical: 4),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: swatch,
              borderRadius: BorderRadius.circular(GsRadius.sm),
            ),
            alignment: Alignment.center,
            child: Text(line.emoji, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Text(
              '${line.quantity} × ${line.name}',
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: GsType.sm,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(
            formatRupees(line.lineTotal),
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: GsType.sm,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Address card
// ───────────────────────────────────────────────────────────────────────────

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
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
              color: GsColors.greenLight,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.home_outlined,
                color: GsColors.green, size: 20),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deliver to ${order.address.label}',
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  order.address.oneLine,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    height: 1.4,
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

// ───────────────────────────────────────────────────────────────────────────
// Totals card
// ───────────────────────────────────────────────────────────────────────────

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        children: [
          _row('Subtotal', formatRupees(order.subtotalInr)),
          const SizedBox(height: 4),
          _row('Platform fee', formatRupees(order.platformFeeInr)),
          const SizedBox(height: GsSpacing.sm),
          const Divider(color: GsColors.lineSoft, height: 1),
          const SizedBox(height: GsSpacing.sm),
          _row('Total', formatRupees(order.totalInr), bold: true),
        ],
      ),
    );
  }

  Widget _row(String l, String v, {bool bold = false}) => Row(
        children: [
          Text(
            l,
            style: TextStyle(
              color: bold ? GsColors.ink : GsColors.ink2,
              fontSize: bold ? GsType.md : GsType.sm,
              fontWeight: bold ? FontWeight.w900 : FontWeight.w700,
            ),
          ),
          const Spacer(),
          Text(
            v,
            style: TextStyle(
              color: GsColors.ink,
              fontSize: bold ? 18 : GsType.sm,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      );
}

// ───────────────────────────────────────────────────────────────────────────
// Action row — Chat with maker + Help
// ───────────────────────────────────────────────────────────────────────────

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.sm, GsSpacing.lg, GsSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: GsColors.green,
                side:
                    const BorderSide(color: GsColors.green, width: 1.5),
                minimumSize:
                    const Size.fromHeight(GsSpacing.primaryTap),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                textStyle: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w900),
              ),
              icon: const Icon(Icons.chat_bubble_outline, size: 18),
              label: const Text('Chat with maker'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'In-app chat coming in Phase 5. Phone numbers stay '
                      'private on both sides.',
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: GsSpacing.sm),
          IconButton(
            style: IconButton.styleFrom(
              foregroundColor: GsColors.ink2,
              minimumSize: const Size(
                  GsSpacing.primaryTap, GsSpacing.primaryTap),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                side: const BorderSide(color: GsColors.line, width: 1.5),
              ),
            ),
            icon: const Icon(Icons.help_outline),
            onPressed: () => context.go(GsRoutes.help),
          ),
        ],
      ),
    );
  }
}
