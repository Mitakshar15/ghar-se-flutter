import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/maker_orders_repository.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/maker_order.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:intl/intl.dart';

/// MakerOrdersScreen — maker's inbox of orders. Tabbed New / Preparing /
/// Ready / Past with per-tab action buttons.
class MakerOrdersScreen extends ConsumerStatefulWidget {
  const MakerOrdersScreen({super.key});

  @override
  ConsumerState<MakerOrdersScreen> createState() =>
      _MakerOrdersScreenState();
}

enum _Bucket { newOrders, preparing, ready, past }

class _MakerOrdersScreenState extends ConsumerState<MakerOrdersScreen> {
  _Bucket _bucket = _Bucket.newOrders;

  @override
  Widget build(BuildContext context) {
    final inbox = ref.watch(makerInboxProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Orders',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: inbox.maybeWhen(
            data: (orders) => _TabRow(
              counts: _bucketCounts(orders),
              selected: _bucket,
              onSelect: (b) => setState(() => _bucket = b),
            ),
            orElse: () => _TabRow(
              counts: const _Counts(),
              selected: _bucket,
              onSelect: (b) => setState(() => _bucket = b),
            ),
          ),
        ),
      ),
      body: inbox.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: GsColors.green)),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (orders) {
          final visible = _filter(orders, _bucket);
          if (visible.isEmpty) {
            return _Empty(bucket: _bucket);
          }
          return RefreshIndicator(
            color: GsColors.green,
            onRefresh: () async {
              ref.invalidate(makerInboxProvider);
              await ref.read(makerInboxProvider.future);
            },
            child: ListView.builder(
              padding:
                  const EdgeInsets.only(top: 4, bottom: 32),
              itemCount: visible.length,
              itemBuilder: (_, i) =>
                  _OrderCard(order: visible[i]),
            ),
          );
        },
      ),
    );
  }

  _Counts _bucketCounts(List<MakerOrder> orders) => _Counts(
        newOrders: orders
            .where((o) => o.status == MakerOrderStatus.newOrder)
            .length,
        preparing: orders
            .where((o) =>
                o.status == MakerOrderStatus.accepted ||
                o.status == MakerOrderStatus.preparing)
            .length,
        ready:
            orders.where((o) => o.status == MakerOrderStatus.ready).length,
        past: orders.where((o) => !o.status.isOpen).length,
      );

  List<MakerOrder> _filter(List<MakerOrder> orders, _Bucket b) {
    return switch (b) {
      _Bucket.newOrders =>
        orders.where((o) => o.status == MakerOrderStatus.newOrder).toList(),
      _Bucket.preparing => orders
          .where((o) =>
              o.status == MakerOrderStatus.accepted ||
              o.status == MakerOrderStatus.preparing)
          .toList(),
      _Bucket.ready =>
        orders.where((o) => o.status == MakerOrderStatus.ready).toList(),
      _Bucket.past => orders.where((o) => !o.status.isOpen).toList(),
    };
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Tab row
// ───────────────────────────────────────────────────────────────────────────

class _Counts {
  const _Counts({
    this.newOrders = 0,
    this.preparing = 0,
    this.ready = 0,
    this.past = 0,
  });
  final int newOrders;
  final int preparing;
  final int ready;
  final int past;
}

class _TabRow extends StatelessWidget {
  const _TabRow({
    required this.counts,
    required this.selected,
    required this.onSelect,
  });
  final _Counts counts;
  final _Bucket selected;
  final ValueChanged<_Bucket> onSelect;

  @override
  Widget build(BuildContext context) {
    final entries = <(_Bucket, String, int)>[
      (_Bucket.newOrders, 'New', counts.newOrders),
      (_Bucket.preparing, 'Preparing', counts.preparing),
      (_Bucket.ready, 'Ready', counts.ready),
      (_Bucket.past, 'Past', counts.past),
    ];
    return Container(
      color: GsColors.canvas,
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, 0, GsSpacing.lg, GsSpacing.sm),
      child: Row(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            Expanded(
              child: _Pill(
                label: entries[i].$2,
                count: entries[i].$3,
                active: entries[i].$1 == selected,
                onTap: () => onSelect(entries[i].$1),
              ),
            ),
            if (i != entries.length - 1) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
  });
  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? GsColors.green : GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.md),
        onTap: onTap,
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: active ? Colors.white : GsColors.ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
              if (count > 0) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: active
                        ? Colors.white.withValues(alpha: 0.25)
                        : GsColors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Order card
// ───────────────────────────────────────────────────────────────────────────

class _OrderCard extends ConsumerWidget {
  const _OrderCard({required this.order});
  final MakerOrder order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dueIn = order.dueBy.difference(DateTime.now());
    final urgent = dueIn.inHours < 24 && order.status.isOpen;

    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(
          color: urgent ? GsColors.saffron : GsColors.line,
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _BuyerAvatar(initials: order.buyerInitials),
                const SizedBox(width: GsSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.buyerDisplayName,
                        style: const TextStyle(
                          color: GsColors.ink,
                          fontSize: GsType.md,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        '${order.id} · ${order.totalQuantity} items',
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatRupees(order.makerPayoutInr),
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.md,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Text(
                      'your payout',
                      style: TextStyle(
                        color: GsColors.ink3,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: GsSpacing.sm),
            for (final l in order.lines) _ItemLine(line: l),
            if (order.note != null && order.note!.isNotEmpty) ...[
              const SizedBox(height: GsSpacing.sm),
              Container(
                padding: const EdgeInsets.all(GsSpacing.sm),
                decoration: BoxDecoration(
                  color: GsColors.cream,
                  borderRadius: BorderRadius.circular(GsRadius.sm),
                  border: Border.all(color: GsColors.brassLight),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.sticky_note_2_outlined,
                        size: 16, color: GsColors.brassDark),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.note!,
                        style: const TextStyle(
                          color: GsColors.ink,
                          fontSize: GsType.xs,
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: GsSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 14,
                  color: urgent ? GsColors.saffronDark : GsColors.ink2,
                ),
                const SizedBox(width: 4),
                Text(
                  'Due ${DateFormat('EEE h:mm a').format(order.dueBy)}',
                  style: TextStyle(
                    color: urgent ? GsColors.saffronDark : GsColors.ink2,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text('·',
                      style: TextStyle(color: GsColors.ink3)),
                ),
                const Icon(Icons.place_outlined,
                    size: 14, color: GsColors.ink2),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    order.address.line1,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.xs,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: GsSpacing.sm),
            _Actions(order: order),
          ],
        ),
      ),
    );
  }
}

class _BuyerAvatar extends StatelessWidget {
  const _BuyerAvatar({required this.initials});
  final String initials;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: GsColors.greenLight,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          color: GsColors.green,
          fontSize: 14,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _ItemLine extends StatelessWidget {
  const _ItemLine({required this.line});
  final CartLine line;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(line.emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 6),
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
// Per-status action buttons
// ───────────────────────────────────────────────────────────────────────────

class _Actions extends ConsumerWidget {
  const _Actions({required this.order});
  final MakerOrder order;

  Future<void> _move(
    BuildContext context,
    WidgetRef ref,
    MakerOrderStatus to,
    String successCopy,
  ) async {
    await ref
        .read(makerOrdersRepositoryProvider)
        .updateStatus(order.id, to);
    ref.invalidate(makerInboxProvider);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: GsColors.green,
        behavior: SnackBarBehavior.floating,
        content: Text(
          successCopy,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    switch (order.status) {
      case MakerOrderStatus.newOrder:
        return Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: GsColors.danger,
                  side: const BorderSide(
                      color: GsColors.dangerLight, width: 1.5),
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  textStyle: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w900),
                ),
                onPressed: () => _move(
                    context, ref, MakerOrderStatus.rejected, 'Rejected'),
                child: const Text('Reject'),
              ),
            ),
            const SizedBox(width: GsSpacing.sm),
            Expanded(
              flex: 2,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: GsColors.green,
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  textStyle: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w900),
                ),
                onPressed: () => _move(
                    context, ref, MakerOrderStatus.accepted, 'Accepted'),
                child: const Text('Accept'),
              ),
            ),
          ],
        );
      case MakerOrderStatus.accepted:
        return _PrimaryButton(
          label: 'Start preparing',
          onPressed: () => _move(
              context, ref, MakerOrderStatus.preparing, 'Marked preparing'),
        );
      case MakerOrderStatus.preparing:
        return _PrimaryButton(
          label: 'Mark ready for pickup',
          onPressed: () =>
              _move(context, ref, MakerOrderStatus.ready, 'Ready'),
        );
      case MakerOrderStatus.ready:
        return _PrimaryButton(
          label: 'Handed over',
          background: GsColors.brassDark,
          onPressed: () => _move(
              context, ref, MakerOrderStatus.pickedUp, 'Out for delivery'),
        );
      case MakerOrderStatus.pickedUp:
        return const _StatusFooter(label: 'Out for delivery');
      case MakerOrderStatus.completed:
        return const _StatusFooter(label: 'Delivered');
      case MakerOrderStatus.rejected:
        return const _StatusFooter(
            label: 'Rejected', color: GsColors.danger);
      case MakerOrderStatus.cancelled:
        return const _StatusFooter(
            label: 'Cancelled', color: GsColors.danger);
    }
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onPressed,
    this.background = GsColors.green,
  });
  final String label;
  final VoidCallback onPressed;
  final Color background;
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: background,
        minimumSize: const Size.fromHeight(44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GsRadius.md),
        ),
        textStyle:
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

class _StatusFooter extends StatelessWidget {
  const _StatusFooter({required this.label, this.color = GsColors.green});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(GsRadius.md),
      ),
      alignment: Alignment.center,
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.bucket});
  final _Bucket bucket;
  @override
  Widget build(BuildContext context) {
    final copy = switch (bucket) {
      _Bucket.newOrders => (
          'No new orders',
          'You will see them here the moment a buyer places one.',
          '📥'
        ),
      _Bucket.preparing => (
          'Nothing on the stove',
          'Accepted orders that you start preparing will show up here.',
          '🍳'
        ),
      _Bucket.ready => (
          'Nothing ready right now',
          'When an order is ready for pickup, mark it from Preparing.',
          '📦'
        ),
      _Bucket.past => (
          'No past orders yet',
          'Delivered and rejected orders accumulate here.',
          '📚'
        ),
    };
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(copy.$3, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: GsSpacing.md),
            Text(
              copy.$1,
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              copy.$2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
