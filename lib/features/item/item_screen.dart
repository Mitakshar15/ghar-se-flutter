import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/item_repository.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/features/cart/cart_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// ItemScreen — buyer-facing item detail.
///
/// Big hero swatch + emoji at the top, name + price + lead time, maker
/// chip linking to the maker profile, FSSAI/escrow microcopy, a sticky
/// quantity stepper + add-to-cart CTA along the bottom.
class ItemScreen extends ConsumerStatefulWidget {
  const ItemScreen({required this.id, super.key});
  final String id;

  @override
  ConsumerState<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends ConsumerState<ItemScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(itemDetailProvider(widget.id));

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: detail.when(
        loading: () => const _ItemSkeleton(),
        error: (e, _) => _ItemError(error: e, onBack: () => context.pop()),
        data: (data) => _ItemContent(
          detail: data,
          quantity: _quantity,
          onQuantityChanged: (q) => setState(() => _quantity = q.clamp(1, 99)),
        ),
      ),
      bottomNavigationBar: detail.maybeWhen(
        data: (data) => _StickyBottomBar(
          detail: data,
          quantity: _quantity,
          onQuantityChanged: (q) =>
              setState(() => _quantity = q.clamp(1, 99)),
          onAdd: () => _addToCart(data),
        ),
        orElse: () => null,
      ),
    );
  }

  void _addToCart(ItemDetail detail) {
    ref.read(cartControllerProvider.notifier).add(
          item: detail.item,
          makerId: detail.item.makerId,
          makerName: detail.makerName,
          quantity: _quantity,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: GsColors.green,
        behavior: SnackBarBehavior.floating,
        content: Text(
          '$_quantity × ${detail.item.name} added to cart',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'VIEW',
          textColor: Colors.white,
          onPressed: () => context.go(GsRoutes.cart),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Content
// ───────────────────────────────────────────────────────────────────────────

class _ItemContent extends StatelessWidget {
  const _ItemContent({
    required this.detail,
    required this.quantity,
    required this.onQuantityChanged,
  });

  final ItemDetail detail;
  final int quantity;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final item = detail.item;
    final swatch = Color(int.parse('FF${item.swatchHex}', radix: 16));

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _Hero(item: item, swatch: swatch),
        ),
        SliverToBoxAdapter(child: _NameBlock(item: item)),
        SliverToBoxAdapter(child: _MakerChip(detail: detail)),
        SliverToBoxAdapter(child: _LeadTimeRow(item: item)),
        SliverToBoxAdapter(child: _SurakshaCard()),
        if (detail.related.isNotEmpty)
          SliverToBoxAdapter(child: _RelatedRow(related: detail.related)),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Hero — emoji on swatch, back + share
// ───────────────────────────────────────────────────────────────────────────

class _Hero extends StatelessWidget {
  const _Hero({required this.item, required this.swatch});
  final Item item;
  final Color swatch;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: swatch,
              child: Center(
                child: Text(item.emoji,
                    style: const TextStyle(fontSize: 128)),
              ),
            ),
          ),
          Positioned(
            left: GsSpacing.md,
            top: 0,
            right: GsSpacing.md,
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  _CircleAction(
                    icon: Icons.arrow_back,
                    onTap: () => context.pop(),
                  ),
                  const Spacer(),
                  _CircleAction(icon: Icons.ios_share, onTap: () {}),
                  const SizedBox(width: GsSpacing.sm),
                  _CircleAction(icon: Icons.favorite_border, onTap: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.95),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: GsColors.ink, size: 20),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Name + price + tags
// ───────────────────────────────────────────────────────────────────────────

class _NameBlock extends StatelessWidget {
  const _NameBlock({required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: GsColors.canvas,
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.lg, GsSpacing.lg, GsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (item.veg) const _VegDot(),
              if (item.veg) const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.name,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRupees(item.priceInr),
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  item.unitLabel,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (item.tags.isNotEmpty) ...[
            const SizedBox(height: GsSpacing.sm),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in item.tags) _ItemTag(label: t),
              ],
            ),
          ],
          if (item.soldThisMonth > 0) ...[
            const SizedBox(height: GsSpacing.sm),
            Row(
              children: [
                const Icon(Icons.trending_up,
                    size: 16, color: GsColors.saffron),
                const SizedBox(width: 4),
                Text(
                  '${item.soldThisMonth} sold this month in Sirsi',
                  style: const TextStyle(
                    color: GsColors.saffronDark,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemTag extends StatelessWidget {
  const _ItemTag({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: GsColors.brassLight,
        borderRadius: BorderRadius.circular(GsRadius.xl),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: GsColors.brassDark,
          fontSize: GsType.xs,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _VegDot extends StatelessWidget {
  const _VegDot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        border: Border.all(color: GsColors.veg, width: 1.8),
        borderRadius: BorderRadius.circular(2),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 6,
        height: 6,
        decoration: const BoxDecoration(
          color: GsColors.veg,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Maker chip
// ───────────────────────────────────────────────────────────────────────────

class _MakerChip extends StatelessWidget {
  const _MakerChip({required this.detail});
  final ItemDetail detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(GsSpacing.lg),
      child: Material(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(GsRadius.lg),
          onTap: () =>
              context.push(GsRoutes.makerDetail(detail.item.makerId)),
          child: Container(
            padding: const EdgeInsets.all(GsSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(GsRadius.lg),
              border: Border.all(color: GsColors.line, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: GsColors.greenLight,
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.store_outlined,
                    color: GsColors.green,
                    size: 24,
                  ),
                ),
                const SizedBox(width: GsSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              detail.makerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: GsColors.ink,
                                fontSize: GsType.md,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          if (detail.makerVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.verified,
                                size: 14, color: GsColors.green),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '★ ${detail.makerRating.toStringAsFixed(1)} · '
                        '${detail.makerLocality}',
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
// Lead time row
// ───────────────────────────────────────────────────────────────────────────

class _LeadTimeRow extends StatelessWidget {
  const _LeadTimeRow({required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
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
                  'Ready in ${formatDaysAway(item.leadTimeDays)}',
                  style: const TextStyle(
                    color: GsColors.saffronDark,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Home-cooked fresh after you order — not from a shelf.',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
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
// Suraksha trust card
// ───────────────────────────────────────────────────────────────────────────

class _SurakshaCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(GsSpacing.lg),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: const Column(
        children: [
          _SurakshaLine(
            icon: Icons.shield_outlined,
            title: 'Payment held in escrow',
            sub: 'Maker is paid only after you receive your order.',
          ),
          SizedBox(height: GsSpacing.sm),
          _SurakshaLine(
            icon: Icons.replay,
            title: '24h refund window',
            sub: 'Full refund if the order is spoiled or late.',
          ),
          SizedBox(height: GsSpacing.sm),
          _SurakshaLine(
            icon: Icons.verified,
            title: 'KYC-verified maker',
            sub: 'FSSAI license + hygiene grade on file.',
          ),
        ],
      ),
    );
  }
}

class _SurakshaLine extends StatelessWidget {
  const _SurakshaLine({
    required this.icon,
    required this.title,
    required this.sub,
  });
  final IconData icon;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: GsColors.green, size: 20),
        const SizedBox(width: GsSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: GsColors.ink,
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
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Related items row
// ───────────────────────────────────────────────────────────────────────────

class _RelatedRow extends StatelessWidget {
  const _RelatedRow({required this.related});
  final List<Item> related;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(
              GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.sm),
          child: Text(
            'More from this kitchen',
            style: TextStyle(
              color: GsColors.ink,
              fontSize: GsType.lg,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        SizedBox(
          height: 156,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
            itemCount: related.length,
            separatorBuilder: (_, _) => const SizedBox(width: GsSpacing.sm),
            itemBuilder: (_, i) => _RelatedCard(item: related[i]),
          ),
        ),
      ],
    );
  }
}

class _RelatedCard extends StatelessWidget {
  const _RelatedCard({required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${item.swatchHex}', radix: 16));
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: () => context.replace(GsRoutes.itemDetail(item.id)),
        child: Container(
          width: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(GsRadius.lg),
                  topRight: Radius.circular(GsRadius.lg),
                ),
                child: SizedBox(
                  height: 80,
                  child: ColoredBox(
                    color: swatch,
                    child: Center(
                      child: Text(item.emoji,
                          style: const TextStyle(fontSize: 40)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(GsSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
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
                      formatRupees(item.priceInr),
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.sm,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sticky bottom bar — quantity stepper + add-to-cart
// ───────────────────────────────────────────────────────────────────────────

class _StickyBottomBar extends StatelessWidget {
  const _StickyBottomBar({
    required this.detail,
    required this.quantity,
    required this.onQuantityChanged,
    required this.onAdd,
  });
  final ItemDetail detail;
  final int quantity;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final total = detail.item.priceInr * quantity;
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
            _QuantityStepper(
              quantity: quantity,
              onChanged: onQuantityChanged,
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: detail.item.paused
                      ? GsColors.ink3
                      : GsColors.green,
                  minimumSize:
                      const Size.fromHeight(GsSpacing.primaryTap),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  textStyle: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w900),
                ),
                onPressed: detail.item.paused ? null : onAdd,
                child: Text(
                  detail.item.paused
                      ? 'Currently paused'
                      : 'Add ${formatRupees(total)} to cart',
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
      decoration: BoxDecoration(
        color: GsColors.canvas2,
        borderRadius: BorderRadius.circular(GsRadius.md),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          _StepBtn(icon: Icons.remove, onTap: () => onChanged(quantity - 1)),
          SizedBox(
            width: 36,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          _StepBtn(icon: Icons.add, onTap: () => onChanged(quantity + 1)),
        ],
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: SizedBox(
        width: 40,
        height: GsSpacing.primaryTap,
        child: Icon(icon, color: GsColors.ink, size: 20),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Skeleton + error
// ───────────────────────────────────────────────────────────────────────────

class _ItemSkeleton extends StatelessWidget {
  const _ItemSkeleton();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(height: 280, color: GsColors.canvas3),
        const SizedBox(height: GsSpacing.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
          child: Column(
            children: [
              Container(
                height: 28,
                decoration: BoxDecoration(
                  color: GsColors.canvas3,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: GsSpacing.sm),
              Container(
                height: 20,
                width: 120,
                decoration: BoxDecoration(
                  color: GsColors.canvas3,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ItemError extends StatelessWidget {
  const _ItemError({required this.error, required this.onBack});
  final Object error;
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 48, color: GsColors.ink3),
            const SizedBox(height: GsSpacing.md),
            const Text(
              'Could not load item',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: GsColors.ink2),
            ),
            const SizedBox(height: GsSpacing.md),
            FilledButton(
              onPressed: onBack,
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
