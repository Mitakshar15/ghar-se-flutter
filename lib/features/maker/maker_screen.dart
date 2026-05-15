import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/maker_repository.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/domain/maker_profile.dart';
import 'package:gharse_mobile/domain/review.dart';
import 'package:gharse_mobile/features/cart/cart_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// MakerScreen — buyer-facing maker profile.
///
/// Sections: banner header → trust/capacity strip → tabbed Menu / Reviews
/// / About. Add-to-cart writes to [cartControllerProvider]; the screen
/// surfaces the line count via a sticky "View cart" bar when non-empty.
class MakerScreen extends ConsumerStatefulWidget {
  const MakerScreen({required this.id, super.key});
  final String id;

  @override
  ConsumerState<MakerScreen> createState() => _MakerScreenState();
}

enum _MakerTab { menu, reviews, about }

class _MakerScreenState extends ConsumerState<MakerScreen> {
  _MakerTab _tab = _MakerTab.menu;

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(makerProvider(widget.id));

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: profile.when(
        loading: () => const _MakerSkeleton(),
        error: (e, _) => _MakerError(error: e, onBack: () => context.pop()),
        data: (data) => _MakerContent(
          id: widget.id,
          profile: data,
          tab: _tab,
          onTabChanged: (t) => setState(() => _tab = t),
        ),
      ),
      bottomNavigationBar: const _ViewCartBar(),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Content
// ───────────────────────────────────────────────────────────────────────────

class _MakerContent extends ConsumerWidget {
  const _MakerContent({
    required this.id,
    required this.profile,
    required this.tab,
    required this.onTabChanged,
  });

  final String id;
  final MakerProfile profile;
  final _MakerTab tab;
  final ValueChanged<_MakerTab> onTabChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(makerItemsProvider(id));
    final reviews = ref.watch(makerReviewsProvider(id));

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _Banner(profile: profile)),
        SliverToBoxAdapter(child: _IdentityBlock(profile: profile)),
        SliverToBoxAdapter(child: _CapacityStrip(profile: profile)),
        SliverPersistentHeader(
          pinned: true,
          delegate: _TabBarDelegate(tab: tab, onChanged: onTabChanged),
        ),
        switch (tab) {
          _MakerTab.menu => _MenuSliver(profile: profile, items: items),
          _MakerTab.reviews =>
            _ReviewsSliver(profile: profile, reviews: reviews),
          _MakerTab.about => _AboutSliver(profile: profile),
        },
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Banner — emoji on swatch + back button + heart + share
// ───────────────────────────────────────────────────────────────────────────

class _Banner extends StatelessWidget {
  const _Banner({required this.profile});
  final MakerProfile profile;

  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${profile.bannerHex}', radix: 16));
    return SizedBox(
      height: 220,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: swatch,
              child: Center(
                child: Text(
                  profile.bannerEmoji,
                  style: const TextStyle(fontSize: 96),
                ),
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
// Identity block — name + verified + rating + locality + specialities
// ───────────────────────────────────────────────────────────────────────────

class _IdentityBlock extends StatelessWidget {
  const _IdentityBlock({required this.profile});
  final MakerProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: GsColors.canvas,
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.md),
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
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              if (profile.verified)
                const Icon(Icons.verified, color: GsColors.green, size: 22),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'by ${profile.owner} · ${profile.yearsActive} years in Sirsi',
            style: const TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.sm,
            ),
          ),
          const SizedBox(height: GsSpacing.sm),
          Row(
            children: [
              _RatingPill(rating: profile.rating, reviews: profile.reviews),
              const SizedBox(width: GsSpacing.sm),
              const Icon(Icons.place_outlined, size: 16, color: GsColors.ink2),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  '${profile.locality} · '
                  '${formatDistanceKm(profile.distanceKm)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                  ),
                ),
              ),
            ],
          ),
          if (profile.specialities.isNotEmpty) ...[
            const SizedBox(height: GsSpacing.sm),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final s in profile.specialities)
                  _SpecialityChip(label: s),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating, required this.reviews});
  final double rating;
  final int reviews;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: GsColors.green,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 14, color: Colors.white),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '· $reviews reviews',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecialityChip extends StatelessWidget {
  const _SpecialityChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: GsColors.canvas2,
        borderRadius: BorderRadius.circular(GsRadius.xl),
        border: Border.all(color: GsColors.line),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: GsColors.ink,
          fontSize: GsType.xs,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Capacity / trust strip
// ───────────────────────────────────────────────────────────────────────────

class _CapacityStrip extends StatelessWidget {
  const _CapacityStrip({required this.profile});
  final MakerProfile profile;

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
          Row(
            children: [
              _StatCell(
                icon: Icons.schedule,
                label: 'Lead time',
                value: 'Ready in ${formatDaysAway(profile.leadTimeDays)}',
              ),
              _Divider(),
              _StatCell(
                icon: Icons.factory_outlined,
                label: 'Monthly capacity',
                value: '${profile.monthlyCapacity} orders',
              ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          const Divider(color: GsColors.lineSoft, height: 1),
          const SizedBox(height: GsSpacing.sm),
          Row(
            children: [
              _StatCell(
                icon: Icons.shield_outlined,
                label: 'Hygiene',
                value: 'Grade ${profile.hygieneGrade}',
              ),
              _Divider(),
              _StatCell(
                icon: Icons.badge_outlined,
                label: 'FSSAI',
                value: profile.fssaiNumber,
                valueFontSize: 11,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.icon,
    required this.label,
    required this.value,
    this.valueFontSize = 13,
  });
  final IconData icon;
  final String label;
  final String value;
  final double valueFontSize;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: GsColors.ink2),
              const SizedBox(width: 4),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: GsColors.ink,
              fontSize: valueFontSize,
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
      height: 32,
      color: GsColors.lineSoft,
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.sm),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Tab bar (Menu / Reviews / About)
// ───────────────────────────────────────────────────────────────────────────

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate({required this.tab, required this.onChanged});
  final _MakerTab tab;
  final ValueChanged<_MakerTab> onChanged;

  @override
  double get minExtent => 52;
  @override
  double get maxExtent => 52;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: GsColors.canvas2,
      padding:
          const EdgeInsets.symmetric(horizontal: GsSpacing.lg, vertical: 6),
      child: Row(
        children: [
          for (final t in _MakerTab.values)
            Expanded(
              child: _TabPill(
                label: switch (t) {
                  _MakerTab.menu => 'Menu',
                  _MakerTab.reviews => 'Reviews',
                  _MakerTab.about => 'About',
                },
                active: t == tab,
                onTap: () => onChanged(t),
              ),
            ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) => old.tab != tab;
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Material(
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
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Menu sliver
// ───────────────────────────────────────────────────────────────────────────

class _MenuSliver extends StatelessWidget {
  const _MenuSliver({required this.profile, required this.items});
  final MakerProfile profile;
  final AsyncValue<List<Item>> items;

  @override
  Widget build(BuildContext context) {
    return items.when(
      loading: () => const SliverToBoxAdapter(child: _ListSkeleton()),
      error: (e, _) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(GsSpacing.lg),
          child: Text('Could not load menu: $e'),
        ),
      ),
      data: (data) => SliverList.separated(
        itemCount: data.length,
        separatorBuilder: (_, _) =>
            const Divider(color: GsColors.lineSoft, height: 1),
        itemBuilder: (_, i) =>
            _MenuRow(item: data[i], maker: profile),
      ),
    );
  }
}

class _MenuRow extends ConsumerWidget {
  const _MenuRow({required this.item, required this.maker});
  final Item item;
  final MakerProfile maker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartControllerProvider);
    final inCart = cart.lineFor(item.id)?.quantity ?? 0;
    final swatch = Color(int.parse('FF${item.swatchHex}', radix: 16));

    return InkWell(
      onTap: () => context.push(GsRoutes.itemDetail(item.id)),
      child: Container(
        color: GsColors.canvas,
        padding: const EdgeInsets.all(GsSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: swatch,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              alignment: Alignment.center,
              child: Text(item.emoji, style: const TextStyle(fontSize: 36)),
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (item.veg) const _VegDot(),
                      if (item.veg) const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: GsColors.ink,
                            fontSize: GsType.md,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      if (item.paused) ...[
                        const SizedBox(width: 6),
                        const _PausedTag(),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${formatRupees(item.priceInr)} ${item.unitLabel}',
                    style: const TextStyle(
                      color: GsColors.ink,
                      fontSize: GsType.sm,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.schedule,
                          size: 13, color: GsColors.ink3),
                      const SizedBox(width: 3),
                      Text(
                        'Ready in ${formatDaysAway(item.leadTimeDays)}',
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                        ),
                      ),
                      if (item.soldThisMonth > 0) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.trending_up,
                            size: 13, color: GsColors.ink3),
                        const SizedBox(width: 3),
                        Text(
                          '${item.soldThisMonth} sold this month',
                          style: const TextStyle(
                            color: GsColors.ink2,
                            fontSize: GsType.xs,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: GsSpacing.sm),
            _AddButton(
              quantity: inCart,
              disabled: item.paused,
              onAdd: () => ref
                  .read(cartControllerProvider.notifier)
                  .add(
                    item: item,
                    makerId: maker.id,
                    makerName: maker.name,
                  ),
              onIncrement: () => ref
                  .read(cartControllerProvider.notifier)
                  .setQuantity(item.id, inCart + 1),
              onDecrement: () => ref
                  .read(cartControllerProvider.notifier)
                  .setQuantity(item.id, inCart - 1),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({
    required this.quantity,
    required this.disabled,
    required this.onAdd,
    required this.onIncrement,
    required this.onDecrement,
  });
  final int quantity;
  final bool disabled;
  final VoidCallback onAdd;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    if (disabled) {
      return Container(
        width: 80,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: GsColors.canvas3,
          borderRadius: BorderRadius.circular(GsRadius.md),
        ),
        child: const Text(
          'Paused',
          style: TextStyle(
            color: GsColors.ink3,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
    }
    if (quantity == 0) {
      return SizedBox(
        width: 80,
        height: 36,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: GsColors.green,
            side: const BorderSide(color: GsColors.green, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            padding: EdgeInsets.zero,
            textStyle: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w900),
          ),
          onPressed: onAdd,
          child: const Text('ADD'),
        ),
      );
    }
    return Container(
      width: 96,
      height: 36,
      decoration: BoxDecoration(
        color: GsColors.green,
        borderRadius: BorderRadius.circular(GsRadius.md),
      ),
      child: Row(
        children: [
          _StepIcon(icon: Icons.remove, onTap: onDecrement),
          Expanded(
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          _StepIcon(icon: Icons.add, onTap: onIncrement),
        ],
      ),
    );
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 32,
        height: 36,
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _VegDot extends StatelessWidget {
  const _VegDot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        border: Border.all(color: GsColors.veg, width: 1.5),
        borderRadius: BorderRadius.circular(2),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 5,
        height: 5,
        decoration: const BoxDecoration(
          color: GsColors.veg,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _PausedTag extends StatelessWidget {
  const _PausedTag();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: GsColors.canvas3,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        'PAUSED',
        style: TextStyle(
          color: GsColors.ink3,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Reviews sliver
// ───────────────────────────────────────────────────────────────────────────

class _ReviewsSliver extends StatelessWidget {
  const _ReviewsSliver({required this.profile, required this.reviews});
  final MakerProfile profile;
  final AsyncValue<List<Review>> reviews;

  @override
  Widget build(BuildContext context) {
    return reviews.when(
      loading: () => const SliverToBoxAdapter(child: _ListSkeleton()),
      error: (e, _) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(GsSpacing.lg),
          child: Text('Could not load reviews: $e'),
        ),
      ),
      data: (data) {
        if (data.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(GsSpacing.xl),
              child: Center(
                child: Text(
                  'No reviews yet.',
                  style: TextStyle(color: GsColors.ink2),
                ),
              ),
            ),
          );
        }
        return SliverList.builder(
          itemCount: data.length + 1,
          itemBuilder: (_, i) {
            if (i == 0) return _ReviewSummary(profile: profile);
            return _ReviewCard(review: data[i - 1]);
          },
        );
      },
    );
  }
}

class _ReviewSummary extends StatelessWidget {
  const _ReviewSummary({required this.profile});
  final MakerProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.lg),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.rating.toStringAsFixed(1),
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: List<Widget>.generate(
                  5,
                  (i) => Icon(
                    i < profile.rating.round()
                        ? Icons.star
                        : Icons.star_border,
                    color: GsColors.brass,
                    size: 14,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${profile.reviews} reviews',
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.xs,
                ),
              ),
            ],
          ),
          const SizedBox(width: GsSpacing.lg),
          const Expanded(
            child: Text(
              'Buyers in Sirsi consistently praise the freshness, the '
              'tamper-evident packaging, and the personal note inside every '
              'order.',
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});
  final Review review;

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
              CircleAvatar(
                radius: 14,
                backgroundColor: GsColors.greenLight,
                child: Text(
                  review.author
                      .split(' ')
                      .where((s) => s.isNotEmpty)
                      .map((s) => s[0])
                      .take(2)
                      .join(),
                  style: const TextStyle(
                    color: GsColors.green,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: GsSpacing.sm),
              Expanded(
                child: Text(
                  review.author,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              for (var i = 0; i < 5; i++)
                Icon(
                  i < review.rating.round()
                      ? Icons.star
                      : Icons.star_border,
                  color: GsColors.brass,
                  size: 13,
                ),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Text(
            review.body,
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: GsType.sm,
              height: 1.4,
            ),
          ),
          const SizedBox(height: GsSpacing.sm),
          Row(
            children: [
              if (review.itemReference != null) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: GsColors.canvas2,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    review.itemReference!,
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.xs,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                '${review.daysAgo} days ago',
                style: const TextStyle(
                  color: GsColors.ink3,
                  fontSize: GsType.xs,
                ),
              ),
              const Spacer(),
              const Icon(Icons.thumb_up_alt_outlined,
                  size: 14, color: GsColors.ink3),
              const SizedBox(width: 3),
              Text(
                '${review.helpfulCount}',
                style: const TextStyle(
                  color: GsColors.ink3,
                  fontSize: GsType.xs,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// About sliver
// ───────────────────────────────────────────────────────────────────────────

class _AboutSliver extends StatelessWidget {
  const _AboutSliver({required this.profile});
  final MakerProfile profile;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(GsSpacing.lg),
      sliver: SliverList.list(children: [
        Container(
          padding: const EdgeInsets.all(GsSpacing.lg),
          decoration: BoxDecoration(
            color: GsColors.canvas,
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'The story',
                style: TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.lg,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: GsSpacing.sm),
              Text(
                profile.bio,
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.sm,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: GsSpacing.md),
        Container(
          padding: const EdgeInsets.all(GsSpacing.lg),
          decoration: BoxDecoration(
            color: GsColors.canvas,
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sirsi Suraksha checks',
                style: TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.lg,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: GsSpacing.sm),
              _AboutLine(
                icon: Icons.verified,
                label: 'KYC verified',
                value: profile.verified ? 'Yes' : 'Pending',
              ),
              _AboutLine(
                icon: Icons.shield,
                label: 'Hygiene grade',
                value: profile.hygieneGrade,
              ),
              _AboutLine(
                icon: Icons.badge,
                label: 'FSSAI number',
                value: profile.fssaiNumber,
              ),
              const _AboutLine(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Payment held in escrow',
                value: 'Yes — released after delivery',
              ),
              const _AboutLine(
                icon: Icons.replay,
                label: 'Refund policy',
                value: 'Full refund within 24h if spoiled or late',
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

class _AboutLine extends StatelessWidget {
  const _AboutLine({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: GsColors.green),
          const SizedBox(width: GsSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.sm,
                    fontWeight: FontWeight.w700,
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
// Sticky "View cart" bar
// ───────────────────────────────────────────────────────────────────────────

class _ViewCartBar extends ConsumerWidget {
  const _ViewCartBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartControllerProvider);
    if (cart.isEmpty) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.md),
        child: Material(
          color: GsColors.green,
          borderRadius: BorderRadius.circular(GsRadius.md),
          child: InkWell(
            onTap: () => context.go(GsRoutes.cart),
            borderRadius: BorderRadius.circular(GsRadius.md),
            child: SizedBox(
              height: GsSpacing.primaryTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
                child: Row(
                  children: [
                    Text(
                      '${cart.totalQuantity} '
                      '${cart.totalQuantity == 1 ? 'item' : 'items'} · '
                      '${formatRupees(cart.subtotalInr)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'VIEW CART',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Loading / error
// ───────────────────────────────────────────────────────────────────────────

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(GsSpacing.lg),
      child: Column(
        children: List.generate(
          4,
          (_) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: GsColors.canvas3,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MakerSkeleton extends StatelessWidget {
  const _MakerSkeleton();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(height: 220, color: GsColors.canvas3),
        const SizedBox(height: GsSpacing.md),
        const _ListSkeleton(),
      ],
    );
  }
}

class _MakerError extends StatelessWidget {
  const _MakerError({required this.error, required this.onBack});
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
              'Could not load maker',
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
