import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/data/repositories/earnings_repository.dart';
import 'package:gharse_mobile/domain/earnings.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// MakerEarningsScreen — payout history + period totals + commission view.
class MakerEarningsScreen extends ConsumerWidget {
  const MakerEarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(earningsProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Earnings',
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
      body: overview.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: GsColors.green)),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (e) => ListView(
          padding: const EdgeInsets.only(bottom: 32),
          children: [
            _HeroCard(period: e.month, unsettledInr: e.unsettledInr),
            _CommissionExplainer(period: e.month),
            const _SectionLabel('All time'),
            _GridStats(e: e),
            const _SectionLabel('Payouts'),
            for (final p in e.recentPayouts) _PayoutRow(p: p),
            const SizedBox(height: GsSpacing.md),
            const _SurakshaFooter(),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.period, required this.unsettledInr});
  final EarningsPeriod period;
  final int unsettledInr;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.md),
      padding: const EdgeInsets.all(GsSpacing.lg),
      decoration: BoxDecoration(
        color: GsColors.ink,
        borderRadius: BorderRadius.circular(GsRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'THIS MONTH',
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
                '${period.orderCount} orders',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Text(
            formatRupees(period.payoutInr),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your payout · ${payoutWindowProse()}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: GsType.sm,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          Container(
            padding: const EdgeInsets.all(GsSpacing.sm),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            child: Row(
              children: [
                const Icon(Icons.schedule,
                    color: GsColors.brass, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Unsettled · ${formatRupees(unsettledInr)} — paid out at '
                    'next bank window',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: GsType.xs,
                      fontWeight: FontWeight.w700,
                    ),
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

class _CommissionExplainer extends StatelessWidget {
  const _CommissionExplainer({required this.period});
  final EarningsPeriod period;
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
          _row('Gross sales',
              formatRupees(period.grossInr), GsColors.ink),
          const SizedBox(height: 6),
          _row(
            'Ghar Se commission '
            '(${commissionDisplay()})',
            '- ${formatRupees(period.commissionInr)}',
            GsColors.ink2,
          ),
          const SizedBox(height: GsSpacing.sm),
          const Divider(color: GsColors.lineSoft, height: 1),
          const SizedBox(height: GsSpacing.sm),
          _row('You earn', formatRupees(period.payoutInr), GsColors.green,
              bold: true),
        ],
      ),
    );
  }

  Widget _row(String label, String value, Color color,
          {bool bold = false}) =>
      Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: bold ? GsColors.ink : GsColors.ink2,
              fontSize: bold ? GsType.md : GsType.sm,
              fontWeight: bold ? FontWeight.w900 : FontWeight.w700,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: bold ? 18 : GsType.sm,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.lg, GsSpacing.lg, GsSpacing.sm),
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

class _GridStats extends StatelessWidget {
  const _GridStats({required this.e});
  final EarningsOverview e;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _Card(period: e.today)),
              const SizedBox(width: GsSpacing.sm),
              Expanded(child: _Card(period: e.week)),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Row(
            children: [
              Expanded(child: _Card(period: e.month)),
              const SizedBox(width: GsSpacing.sm),
              Expanded(child: _Card(period: e.year)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.period});
  final EarningsPeriod period;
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
            period.label.toUpperCase(),
            style: const TextStyle(
              color: GsColors.ink2,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            formatRupees(period.payoutInr),
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${period.orderCount} orders',
            style: const TextStyle(color: GsColors.ink2, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _PayoutRow extends StatelessWidget {
  const _PayoutRow({required this.p});
  final PayoutEntry p;
  @override
  Widget build(BuildContext context) {
    final color = switch (p.status) {
      PayoutStatus.settled => GsColors.veg,
      PayoutStatus.pending => GsColors.saffronDark,
      PayoutStatus.failed => GsColors.danger,
    };
    final bg = switch (p.status) {
      PayoutStatus.settled => GsColors.veg.withValues(alpha: 0.12),
      PayoutStatus.pending => GsColors.saffronLight,
      PayoutStatus.failed => GsColors.dangerLight,
    };
    final label = switch (p.status) {
      PayoutStatus.settled => 'SETTLED',
      PayoutStatus.pending => 'PENDING',
      PayoutStatus.failed => 'FAILED',
    };
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 4),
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
            decoration: const BoxDecoration(
              color: GsColors.greenLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.account_balance,
                color: GsColors.green, size: 20),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatRupees(p.amountInr),
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${DateFormat('d MMM, h:mm a').format(p.settledAt)} · '
                  '${p.orderCount} orders',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  p.bankRef,
                  style: const TextStyle(
                    color: GsColors.ink3,
                    fontSize: GsType.xs,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SurakshaFooter extends StatelessWidget {
  const _SurakshaFooter();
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
              'Payouts hit your Canara account every 24–48 hours after the '
              'buyer confirms delivery. Free FSSAI support, no '
              'subscription fee.',
              style: TextStyle(
                color: GsColors.green,
                fontSize: GsType.xs,
                fontWeight: FontWeight.w700,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
