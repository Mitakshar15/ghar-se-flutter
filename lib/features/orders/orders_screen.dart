import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/order_repository.dart';
import 'package:gharse_mobile/domain/order.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// OrdersScreen — buyer's Orders tab. Active orders surface first (ETA
/// sort), then past orders (placed-at descending).
class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

enum _OrdersTab { active, past }

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  _OrdersTab _tab = _OrdersTab.active;

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(ordersListProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Your orders',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
                GsSpacing.lg, 0, GsSpacing.lg, GsSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: _TabPill(
                    label: 'Active',
                    active: _tab == _OrdersTab.active,
                    onTap: () => setState(() => _tab = _OrdersTab.active),
                  ),
                ),
                const SizedBox(width: GsSpacing.sm),
                Expanded(
                  child: _TabPill(
                    label: 'Past',
                    active: _tab == _OrdersTab.past,
                    onTap: () => setState(() => _tab = _OrdersTab.past),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: orders.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: GsColors.green),
        ),
        error: (e, _) => Center(child: Text('Could not load orders: $e')),
        data: (data) {
          final active = data.where((o) => o.status.isActive).toList();
          final past = data.where((o) => !o.status.isActive).toList();
          final visible = _tab == _OrdersTab.active ? active : past;
          if (visible.isEmpty) {
            return _Empty(tab: _tab);
          }
          return RefreshIndicator(
            color: GsColors.green,
            onRefresh: () async {
              ref.invalidate(ordersListProvider);
              await ref.read(ordersListProvider.future);
            },
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 4, bottom: 24),
              itemCount: visible.length,
              itemBuilder: (_, i) => _OrderCard(order: visible[i]),
            ),
          );
        },
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });
  final String label;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? GsColors.green : GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(GsRadius.md),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.md),
            border: Border.all(
              color: active ? GsColors.green : GsColors.line,
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : GsColors.ink,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});
  final Order order;
  @override
  Widget build(BuildContext context) {
    final swatch = order.lines.isNotEmpty
        ? Color(int.parse('FF${order.lines.first.swatchHex}', radix: 16))
        : GsColors.canvas2;
    final firstLine = order.lines.isNotEmpty ? order.lines.first : null;
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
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
          onTap: () => context.push(GsRoutes.orderTracking(order.id)),
          child: Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: swatch,
                        borderRadius: BorderRadius.circular(GsRadius.md),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        firstLine?.emoji ?? '🍱',
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                    const SizedBox(width: GsSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.makerName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: GsColors.ink,
                              fontSize: GsType.md,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _itemsLine(order),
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
                    Text(
                      formatRupees(order.totalInr),
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.sm,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: GsSpacing.sm),
                Row(
                  children: [
                    _StatusChip(status: order.status),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.status.isDelivered
                            ? 'Delivered ${DateFormat('d MMM').format(order.deliveredAt ?? order.placedAt)}'
                            : 'ETA ${DateFormat('EEE, d MMM').format(order.etaDate)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      order.id,
                      style: const TextStyle(
                        color: GsColors.ink3,
                        fontSize: GsType.xs,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                if (order.status.isDelivered && !order.rated) ...[
                  const SizedBox(height: GsSpacing.sm),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: GsColors.saffronDark,
                      side: const BorderSide(
                          color: GsColors.saffron, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(GsRadius.md),
                      ),
                      minimumSize:
                          const Size.fromHeight(GsSpacing.minTap - 8),
                      textStyle: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w900),
                    ),
                    icon: const Icon(Icons.star_border, size: 16),
                    label: const Text('Rate this order'),
                    onPressed: () => context.push(
                        GsRoutes.rateOrderFor(order.id)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _itemsLine(Order order) {
    if (order.lines.isEmpty) return '';
    final head = order.lines.take(2).map((l) => l.name).join(', ');
    final extra = order.lines.length > 2
        ? ' + ${order.lines.length - 2} more'
        : '';
    return '${order.totalQuantity} items · $head$extra';
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final OrderStatus status;
  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      OrderStatus.placed => (GsColors.greenLight, GsColors.green),
      OrderStatus.confirmed => (GsColors.greenLight, GsColors.green),
      OrderStatus.preparing => (GsColors.saffronLight, GsColors.saffronDark),
      OrderStatus.outForDelivery =>
        (GsColors.saffronLight, GsColors.saffronDark),
      OrderStatus.delivered =>
        (GsColors.veg.withValues(alpha: 0.15), GsColors.veg),
      OrderStatus.cancelled => (GsColors.dangerLight, GsColors.danger),
      OrderStatus.refunded => (GsColors.dangerLight, GsColors.danger),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status.label.toUpperCase(),
        style: TextStyle(
          color: fg,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.tab});
  final _OrdersTab tab;
  @override
  Widget build(BuildContext context) {
    final label = tab == _OrdersTab.active
        ? 'No active orders right now'
        : 'No past orders yet';
    final sub = tab == _OrdersTab.active
        ? 'When you place an order, you can track it here.'
        : 'Once an order is delivered, it will show up here.';
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: GsColors.greenLight,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.receipt_long,
                  color: GsColors.green, size: 36),
            ),
            const SizedBox(height: GsSpacing.lg),
            Text(
              label,
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              sub,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
            const SizedBox(height: GsSpacing.lg),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.green,
                minimumSize:
                    const Size(180, GsSpacing.primaryTap),
              ),
              onPressed: () => context.go(GsRoutes.home),
              child: const Text('Browse home cooks'),
            ),
          ],
        ),
      ),
    );
  }
}
