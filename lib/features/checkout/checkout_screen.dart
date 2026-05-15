import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/data/repositories/order_repository.dart';
import 'package:gharse_mobile/data/repositories/payment_methods_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/payment_method.dart';
import 'package:gharse_mobile/features/cart/cart_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// CheckoutScreen — places an order from the current cart.
///
/// Picks address + payment method, shows totals, surfaces escrow microcopy.
/// On success: clears the cart, invalidates the orders list, navigates to
/// /orders/:id/success.
class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  Address? _address;
  PaymentMethod? _payment;
  bool _placing = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartControllerProvider);
    final addresses = ref.watch(addressesProvider);
    final paymentMethods = ref.watch(paymentMethodsProvider);
    final theme = Theme.of(context);

    // Bind a sensible default the first time the address list loads. The
    // user can still pick a different one from the bottom sheet.
    addresses.whenData((list) {
      if (_address == null && list.isNotEmpty) {
        _address = list.first;
      }
      if (_address != null && !list.any((a) => a.id == _address!.id)) {
        // Selected address was deleted from another screen — fall back.
        _address = list.isEmpty ? null : list.first;
      }
    });

    // Same bind-default behaviour for payment methods.
    paymentMethods.whenData((list) {
      if (_payment == null && list.isNotEmpty) {
        _payment = list.firstWhere(
          (p) => p.isDefault,
          orElse: () => list.first,
        );
      }
    });

    if (cart.isEmpty) {
      return Scaffold(
        appBar: _appBar(context),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(GsSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_bag_outlined,
                    size: 48, color: GsColors.ink3),
                const SizedBox(height: GsSpacing.md),
                const Text(
                  'Nothing to check out',
                  style: TextStyle(
                    color: GsColors.ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your cart is empty. Pick something from a home cook first.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: GsColors.ink2),
                ),
                const SizedBox(height: GsSpacing.md),
                FilledButton(
                  onPressed: () => context.go(GsRoutes.home),
                  style: FilledButton.styleFrom(
                    backgroundColor: GsColors.green,
                    minimumSize: const Size(160, GsSpacing.primaryTap),
                  ),
                  child: const Text('Browse home cooks'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final maxLead = cart.lines
        .map((l) => l.leadTimeDays)
        .fold<int>(0, (a, b) => a > b ? a : b);

    final address = _address;
    final payment = _payment;
    if (address == null || payment == null) {
      return Scaffold(
        backgroundColor: GsColors.canvas2,
        appBar: _appBar(context),
        body: addresses.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: GsColors.green),
          ),
          error: (e, _) =>
              Center(child: Text('Could not load addresses: $e')),
          data: (_) => Center(
            child: Padding(
              padding: const EdgeInsets.all(GsSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.place_outlined,
                      size: 48, color: GsColors.ink3),
                  const SizedBox(height: GsSpacing.md),
                  const Text(
                    'No saved address',
                    style: TextStyle(
                      color: GsColors.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Add an address to place this order.',
                    style: TextStyle(color: GsColors.ink2),
                  ),
                  const SizedBox(height: GsSpacing.md),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GsColors.green,
                      minimumSize:
                          const Size(180, GsSpacing.primaryTap),
                    ),
                    onPressed: () => context.push(GsRoutes.addAddress),
                    child: const Text('Add address'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: _appBar(context),
      body: ListView(
        padding: const EdgeInsets.only(top: GsSpacing.sm, bottom: 180),
        children: [
          _AddressCard(address: address, onChange: _pickAddress),
          _LeadTimeCard(maxLead: maxLead),
          _LinesCard(lines: cart.lines),
          _PaymentCard(payment: payment, onChange: _pickPayment),
          _TotalsCard(cart: cart),
          const _SurakshaCallout(),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(GsSpacing.lg),
              child: Container(
                padding: const EdgeInsets.all(GsSpacing.md),
                decoration: BoxDecoration(
                  color: GsColors.dangerLight,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                  border:
                      Border.all(color: GsColors.danger.withValues(alpha: 0.4)),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: GsColors.danger,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: _PlaceOrderBar(
        cart: cart,
        placing: _placing,
        onPlace: _place,
      ),
    );
  }

  PreferredSizeWidget _appBar(BuildContext context) => AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          onPressed: () => context.pop(),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      );

  Future<void> _pickAddress() async {
    final list =
        ref.read(addressesProvider).value ?? const <Address>[];
    if (list.isEmpty) {
      await context.push(GsRoutes.addAddress);
      return;
    }
    final picked = await _showPicker<Address>(
      title: 'Deliver to',
      options: list,
      isSelected: (a) => a.id == (_address?.id ?? ''),
      labelOf: (a) => a.label,
      subtitleOf: (a) => a.oneLine,
      iconOf: (a) => switch (a.iconName) {
        'home' => Icons.home_outlined,
        'heart' => Icons.favorite_border,
        'work' => Icons.work_outline,
        _ => Icons.place_outlined,
      },
    );
    if (picked != null) setState(() => _address = picked);
  }

  Future<void> _pickPayment() async {
    final list =
        ref.read(paymentMethodsProvider).value ?? const <PaymentMethod>[];
    if (list.isEmpty) return;
    final picked = await _showPicker<PaymentMethod>(
      title: 'Pay with',
      options: list,
      isSelected: (p) => p.id == (_payment?.id ?? ''),
      labelOf: (p) => p.displayName,
      subtitleOf: (p) =>
          p.lastFour.isNotEmpty ? '••• ${p.lastFour}' : p.subtitle,
      iconOf: (p) => _iconForKind(p.kind),
    );
    if (picked != null) setState(() => _payment = picked);
  }

  Future<T?> _showPicker<T>({
    required String title,
    required List<T> options,
    required bool Function(T) isSelected,
    required String Function(T) labelOf,
    required String Function(T) subtitleOf,
    required IconData Function(T) iconOf,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: GsColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(GsRadius.xl)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: GsSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: GsColors.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: GsSpacing.sm),
                for (final opt in options)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: GsSpacing.lg),
                    onTap: () => Navigator.of(ctx).pop(opt),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: GsColors.greenLight,
                        borderRadius: BorderRadius.circular(GsRadius.md),
                      ),
                      alignment: Alignment.center,
                      child: Icon(iconOf(opt),
                          color: GsColors.green, size: 20),
                    ),
                    title: Text(
                      labelOf(opt),
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.md,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    subtitle: Text(
                      subtitleOf(opt),
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                      ),
                    ),
                    trailing: isSelected(opt)
                        ? const Icon(Icons.check_circle,
                            color: GsColors.green)
                        : const Icon(Icons.radio_button_unchecked,
                            color: GsColors.ink3),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _place() async {
    final addr = _address;
    final pay = _payment;
    if (addr == null || pay == null) return;
    setState(() {
      _placing = true;
      _error = null;
    });
    final cart = ref.read(cartControllerProvider);
    try {
      final order = await ref.read(orderRepositoryProvider).placeOrder(
            lines: cart.lines,
            address: addr,
            payment: pay,
          );
      ref.read(cartControllerProvider.notifier).clear();
      ref.invalidate(ordersListProvider);
      if (!mounted) return;
      context.go(GsRoutes.orderSuccessFor(order.id));
    } on MultiMakerCartNotSupported {
      if (!mounted) return;
      setState(() {
        _placing = false;
        _error = 'Your cart has items from more than one maker. '
            'Multi-maker checkout is coming soon — for now, '
            'place separate orders per kitchen.';
      });
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _placing = false;
        _error = 'Could not place your order: $e';
      });
    }
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sub-widgets
// ───────────────────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child, this.padding});
  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: padding ?? const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: child,
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address, required this.onChange});
  final Address address;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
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
            child: Icon(
              switch (address.iconName) {
                'home' => Icons.home_outlined,
                'heart' => Icons.favorite_border,
                'work' => Icons.work_outline,
                _ => Icons.place_outlined,
              },
              color: GsColors.green,
              size: 20,
            ),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'DELIVER TO',
                      style: TextStyle(
                        color: GsColors.ink2,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      address.label,
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.sm,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  address.oneLine,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onChange,
            style: TextButton.styleFrom(
              foregroundColor: GsColors.saffron,
              textStyle:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            ),
            child: const Text('CHANGE'),
          ),
        ],
      ),
    );
  }
}

class _LeadTimeCard extends StatelessWidget {
  const _LeadTimeCard({required this.maxLead});
  final int maxLead;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.saffronLight,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.saffron.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: GsColors.saffron,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child:
                const Icon(Icons.schedule, color: Colors.white, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready by ${formatDaysAway(maxLead)}',
                  style: const TextStyle(
                    color: GsColors.saffronDark,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Cooked fresh after you order. You will get a confirmation '
                  'and an ETA from the maker.',
                  style: TextStyle(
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

class _LinesCard extends StatelessWidget {
  const _LinesCard({required this.lines});
  final List<CartLine> lines;
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(
                GsSpacing.md, 6, GsSpacing.md, GsSpacing.sm),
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
          horizontal: GsSpacing.md, vertical: GsSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: swatch,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: Text(line.emoji, style: const TextStyle(fontSize: 22)),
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
                  '${line.quantity} × ${formatRupees(line.priceInr)}',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                  ),
                ),
              ],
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

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.payment, required this.onChange});
  final PaymentMethod payment;
  final VoidCallback onChange;
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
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
            child: Icon(_iconForKind(payment.kind),
                color: GsColors.green, size: 20),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PAY WITH',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      payment.displayName,
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.sm,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (payment.lastFour.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Text(
                        '••• ${payment.lastFour}',
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                if (payment.subtitle.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    payment.subtitle,
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.xs,
                    ),
                  ),
                ],
              ],
            ),
          ),
          TextButton(
            onPressed: onChange,
            style: TextButton.styleFrom(
              foregroundColor: GsColors.saffron,
              textStyle:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            ),
            child: const Text('CHANGE'),
          ),
        ],
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.cart});
  final CartState cart;
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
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
                'per order. Keeps Ghar Se running.',
          ),
          const SizedBox(height: GsSpacing.sm),
          const Divider(color: GsColors.lineSoft, height: 1),
          const SizedBox(height: GsSpacing.sm),
          _BillRow(
            label: 'You pay',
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
            style: const TextStyle(color: GsColors.ink3, fontSize: 11),
          ),
        ],
      ],
    );
  }
}

class _SurakshaCallout extends StatelessWidget {
  const _SurakshaCallout();
  @override
  Widget build(BuildContext context) {
    return const _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield, color: GsColors.green, size: 18),
              SizedBox(width: 6),
              Text(
                'Sirsi Suraksha',
                style: TextStyle(
                  color: GsColors.green,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            'Your payment goes into escrow. The maker is paid only after '
            'you receive your order. Full refund within 24 hours if '
            'anything is wrong.',
            style: TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.xs,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceOrderBar extends StatelessWidget {
  const _PlaceOrderBar({
    required this.cart,
    required this.placing,
    required this.onPlace,
  });
  final CartState cart;
  final bool placing;
  final VoidCallback onPlace;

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
                  style: TextStyle(color: GsColors.ink2, fontSize: 11),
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
                onPressed: placing ? null : onPlace,
                child: placing
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Place order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _iconForKind(PaymentMethodKind kind) => switch (kind) {
      PaymentMethodKind.upi => Icons.qr_code,
      PaymentMethodKind.card => Icons.credit_card,
      PaymentMethodKind.netBanking => Icons.account_balance,
      PaymentMethodKind.wallet => Icons.account_balance_wallet,
      PaymentMethodKind.cod => Icons.payments,
    };
