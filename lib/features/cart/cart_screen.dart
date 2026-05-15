import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/features/cart/cart_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// CartScreen — items grouped by maker, per-maker subtotal, platform fee,
/// escrow microcopy, and a sticky checkout CTA. Reads from
/// [cartControllerProvider]; never holds local state.
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartControllerProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            const Text(
              'Your cart',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (cart.totalQuantity > 0) ...[
              const SizedBox(width: 8),
              Text(
                '· ${cart.totalQuantity} '
                '${cart.totalQuantity == 1 ? 'item' : 'items'}',
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.sm,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (!cart.isEmpty)
            TextButton(
              onPressed: () => _confirmClear(context, ref),
              style: TextButton.styleFrom(
                foregroundColor: GsColors.danger,
                textStyle:
                    const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              child: const Text('Clear'),
            ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: cart.isEmpty ? const _CartEmpty() : _CartContent(cart: cart),
      bottomNavigationBar:
          cart.isEmpty ? null : _CheckoutBar(cart: cart),
    );
  }

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text(
          'This will remove every item from your cart. You can re-add them '
          'from the maker pages.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: GsColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (ok ?? false) {
      ref.read(cartControllerProvider.notifier).clear();
    }
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Empty state
// ───────────────────────────────────────────────────────────────────────────

class _CartEmpty extends StatelessWidget {
  const _CartEmpty();
  @override
  Widget build(BuildContext context) {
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
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: GsColors.green,
                size: 36,
              ),
            ),
            const SizedBox(height: GsSpacing.lg),
            const Text(
              'Your cart is empty',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pre-order from home cooks in Sirsi — festival sweets, '
              'snacks, pickles, ghee.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
            const SizedBox(height: GsSpacing.lg),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.green,
                minimumSize: const Size(180, GsSpacing.primaryTap),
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

// ───────────────────────────────────────────────────────────────────────────
// Content
// ───────────────────────────────────────────────────────────────────────────

class _CartContent extends StatelessWidget {
  const _CartContent({required this.cart});
  final CartState cart;

  @override
  Widget build(BuildContext context) {
    final groups = cart.linesByMaker;
    return ListView(
      padding: const EdgeInsets.only(top: GsSpacing.sm, bottom: 200),
      children: [
        for (final entry in groups.entries) _MakerGroup(lines: entry.value),
        const SizedBox(height: GsSpacing.md),
        _TotalsCard(cart: cart),
        const SizedBox(height: GsSpacing.md),
        const _SurakshaCallout(),
      ],
    );
  }
}

class _MakerGroup extends ConsumerWidget {
  const _MakerGroup({required this.lines});
  final List<CartLine> lines;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final makerId = lines.first.makerId;
    final makerName = lines.first.makerName;
    final subtotal = lines.fold<int>(0, (s, l) => s + l.lineTotal);
    final maxLead =
        lines.map((l) => l.leadTimeDays).fold<int>(0, (a, b) => a > b ? a : b);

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
          // Maker header
          Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: GsColors.greenLight,
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.store_outlined,
                    color: GsColors.green,
                    size: 18,
                  ),
                ),
                const SizedBox(width: GsSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        makerName,
                        style: const TextStyle(
                          color: GsColors.ink,
                          fontSize: GsType.md,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'Ready in ${formatDaysAway(maxLead)}',
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      context.push(GsRoutes.makerDetail(makerId)),
                  style: TextButton.styleFrom(
                    foregroundColor: GsColors.saffron,
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w900),
                  ),
                  child: const Text('VIEW'),
                ),
              ],
            ),
          ),
          const Divider(color: GsColors.lineSoft, height: 1),
          for (final line in lines) _CartLineRow(line: line),
          const Divider(color: GsColors.lineSoft, height: 1),
          Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Row(
              children: [
                const Text(
                  'Maker subtotal',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  formatRupees(subtotal),
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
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

class _CartLineRow extends ConsumerWidget {
  const _CartLineRow({required this.line});
  final CartLine line;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final swatch = Color(int.parse('FF${line.swatchHex}', radix: 16));
    return InkWell(
      onTap: () => context.push(GsRoutes.itemDetail(line.itemId)),
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.md),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: swatch,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              alignment: Alignment.center,
              child: Text(line.emoji, style: const TextStyle(fontSize: 30)),
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    line.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: GsColors.ink,
                      fontSize: GsType.sm,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${formatRupees(line.priceInr)} ${line.unitLabel}',
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.xs,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: GsSpacing.sm),
            _QuantityStepper(
              quantity: line.quantity,
              onChanged: (q) => ref
                  .read(cartControllerProvider.notifier)
                  .setQuantity(line.itemId, q),
            ),
            const SizedBox(width: GsSpacing.sm),
            SizedBox(
              width: 64,
              child: Text(
                formatRupees(line.lineTotal),
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.sm,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({required this.quantity, required this.onChanged});
  final int quantity;
  final ValueChanged<int> onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: GsColors.green,
        borderRadius: BorderRadius.circular(GsRadius.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => onChanged(quantity - 1),
            child: const SizedBox(
              width: 28,
              height: 32,
              child: Icon(Icons.remove, color: Colors.white, size: 16),
            ),
          ),
          SizedBox(
            width: 24,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          InkWell(
            onTap: () => onChanged(quantity + 1),
            child: const SizedBox(
              width: 28,
              height: 32,
              child: Icon(Icons.add, color: Colors.white, size: 16),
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
  const _TotalsCard({required this.cart});
  final CartState cart;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Column(
        children: [
          _BillRow(
            label: 'Item subtotal',
            value: formatRupees(cart.subtotalInr),
          ),
          const SizedBox(height: 6),
          _BillRow(
            label: 'Platform fee',
            value: formatRupees(cart.platformFeeInr),
            hint: 'Flat ${formatRupees(BusinessTerms.platformFeeInr)} '
                'per order — keeps Ghar Se running.',
          ),
          const SizedBox(height: GsSpacing.sm),
          const Divider(color: GsColors.lineSoft, height: 1),
          const SizedBox(height: GsSpacing.sm),
          _BillRow(
            label: 'Total',
            value: formatRupees(cart.totalInr),
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  const _BillRow({
    required this.label,
    required this.value,
    this.hint,
    this.bold = false,
  });
  final String label;
  final String value;
  final String? hint;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      color: bold ? GsColors.ink : GsColors.ink2,
      fontSize: bold ? GsType.md : GsType.sm,
      fontWeight: bold ? FontWeight.w900 : FontWeight.w700,
    );
    final valueStyle = TextStyle(
      color: GsColors.ink,
      fontSize: bold ? 18 : GsType.sm,
      fontWeight: FontWeight.w900,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: labelStyle),
            const Spacer(),
            Text(value, style: valueStyle),
          ],
        ),
        if (hint != null) ...[
          const SizedBox(height: 2),
          Text(
            hint!,
            style: const TextStyle(
              color: GsColors.ink3,
              fontSize: 11,
            ),
          ),
        ],
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Suraksha callout
// ───────────────────────────────────────────────────────────────────────────

class _SurakshaCallout extends StatelessWidget {
  const _SurakshaCallout();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.greenLighter,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.green.withValues(alpha: 0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.shield, color: GsColors.green, size: 22),
          SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Text(
              'Your payment is held in escrow until you confirm delivery. '
              'Full refund within 24h if anything is wrong.',
              style: TextStyle(
                color: GsColors.green,
                fontSize: GsType.xs,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sticky checkout bar
// ───────────────────────────────────────────────────────────────────────────

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.cart});
  final CartState cart;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: GsColors.canvas,
          border:
              Border(top: BorderSide(color: GsColors.line, width: 1.5)),
        ),
        padding: const EdgeInsets.all(GsSpacing.md),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formatRupees(cart.totalInr),
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1.1,
                  ),
                ),
                const Text(
                  'incl. platform fee',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: GsColors.green,
                  minimumSize:
                      const Size.fromHeight(GsSpacing.primaryTap),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  textStyle: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w900),
                ),
                onPressed: () => context.push(GsRoutes.checkout),
                child: const Text('Proceed to checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
