import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/order_repository.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// OrderSuccessScreen — confirmation after a successful checkout.
class OrderSuccessScreen extends ConsumerWidget {
  const OrderSuccessScreen({required this.id, super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(orderProvider(id));

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: SafeArea(
        child: order.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: GsColors.green),
          ),
          error: (e, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(GsSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline,
                      size: 48, color: GsColors.danger),
                  const SizedBox(height: GsSpacing.md),
                  Text('Could not load order: $e'),
                  const SizedBox(height: GsSpacing.md),
                  FilledButton(
                    onPressed: () => context.go(GsRoutes.home),
                    child: const Text('Go home'),
                  ),
                ],
              ),
            ),
          ),
          data: (data) => SingleChildScrollView(
            padding: const EdgeInsets.all(GsSpacing.xl),
            child: Column(
              children: [
                const SizedBox(height: GsSpacing.xl),
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: GsColors.green,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.check,
                      color: Colors.white, size: 56),
                ),
                const SizedBox(height: GsSpacing.lg),
                const Text(
                  'Order placed!',
                  style: TextStyle(
                    color: GsColors.ink,
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${data.makerName} will confirm shortly',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: GsSpacing.lg),
                Container(
                  padding: const EdgeInsets.all(GsSpacing.lg),
                  decoration: BoxDecoration(
                    color: GsColors.canvas,
                    borderRadius: BorderRadius.circular(GsRadius.lg),
                    border: Border.all(color: GsColors.line, width: 1.5),
                  ),
                  child: Column(
                    children: [
                      _Row(
                        label: 'Order ID',
                        value: data.id,
                      ),
                      const SizedBox(height: GsSpacing.sm),
                      _Row(
                        label: 'Ready by',
                        value: DateFormat('EEE, d MMM').format(data.etaDate),
                      ),
                      const SizedBox(height: GsSpacing.sm),
                      _Row(
                        label: 'Total paid',
                        value: formatRupees(data.totalInr),
                        bold: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: GsSpacing.lg),
                Container(
                  padding: const EdgeInsets.all(GsSpacing.md),
                  decoration: BoxDecoration(
                    color: GsColors.greenLighter,
                    borderRadius: BorderRadius.circular(GsRadius.lg),
                    border: Border.all(
                        color: GsColors.green.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.shield, color: GsColors.green, size: 22),
                      SizedBox(width: GsSpacing.sm),
                      Expanded(
                        child: Text(
                          'Your payment is safe in escrow. The maker is paid '
                          'only after you confirm delivery.',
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
                ),
                const SizedBox(height: GsSpacing.xl),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GsColors.green,
                      minimumSize:
                          const Size.fromHeight(GsSpacing.primaryTap),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(GsRadius.md),
                      ),
                      textStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w900),
                    ),
                    onPressed: () =>
                        context.go(GsRoutes.orderTracking(data.id)),
                    child: const Text('Track order'),
                  ),
                ),
                const SizedBox(height: GsSpacing.sm),
                TextButton(
                  onPressed: () => context.go(GsRoutes.home),
                  style: TextButton.styleFrom(
                    foregroundColor: GsColors.ink2,
                    minimumSize:
                        const Size.fromHeight(GsSpacing.minTap),
                    textStyle: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  child: const Text('Continue shopping'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.bold = false});
  final String label;
  final String value;
  final bool bold;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: GsColors.ink2,
            fontSize: bold ? GsType.md : GsType.sm,
            fontWeight: bold ? FontWeight.w900 : FontWeight.w700,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: GsColors.ink,
            fontSize: bold ? 18 : GsType.sm,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
