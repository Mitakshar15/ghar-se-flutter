import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/data/repositories/home_repository.dart';
import 'package:gharse_mobile/data/repositories/notifications_repository.dart';
import 'package:gharse_mobile/domain/category.dart';
import 'package:gharse_mobile/domain/festival.dart';
import 'package:gharse_mobile/domain/hamper.dart';
import 'package:gharse_mobile/domain/maker_card.dart';
import 'package:gharse_mobile/features/cart/cart_controller.dart';
import 'package:gharse_mobile/features/home/address_picker_sheet.dart';
import 'package:gharse_mobile/features/search/search_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// HomeScreen — buyer's default landing after sign-in. Dense, Swiggy-style
/// feed: top bar, search, festival hero, festival carousel, categories,
/// featured makers, Sirsi Suraksha trust block, upcoming festivals,
/// hampers, Plus CTA.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(homeFeedProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: SafeArea(
        bottom: false,
        child: feed.when(
          loading: () => const _HomeSkeleton(),
          error: (err, _) => _HomeError(
            error: err,
            onRetry: () => ref.invalidate(homeFeedProvider),
          ),
          data: (data) => _HomeContent(
            feed: data,
            onRefresh: () async {
              ref.invalidate(homeFeedProvider);
              await ref.read(homeFeedProvider.future);
            },
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Content
// ───────────────────────────────────────────────────────────────────────────

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.feed, required this.onRefresh});
  final HomeFeed feed;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TopBar(address: feed.address),
        Expanded(
          child: RefreshIndicator(
            color: GsColors.green,
            onRefresh: onRefresh,
            child: ListView(
              padding: const EdgeInsets.only(top: GsSpacing.md, bottom: 96),
              children: [
                const _SearchBar(),
                const SizedBox(height: GsSpacing.md),
                if (feed.heroFestival != null)
                  _FestivalHeroBanner(festival: feed.heroFestival!),
                const SizedBox(height: GsSpacing.lg),
                const _SectionLabel(
                  label: 'Festivals around the corner',
                  trailing: 'See all',
                ),
                const SizedBox(height: GsSpacing.sm),
                _FestivalCountdownCarousel(festivals: feed.festivals),
                const SizedBox(height: GsSpacing.lg),
                _CategoryChipsRow(categories: feed.categories),
                const SizedBox(height: GsSpacing.lg),
                _FeaturedMakersSection(makers: feed.featuredMakers),
                const SizedBox(height: GsSpacing.lg),
                const _SirsiSurakshaBlock(),
                const SizedBox(height: GsSpacing.lg),
                const _SectionLabel(
                  label: 'Curated hampers',
                  trailing: 'See all',
                ),
                const SizedBox(height: GsSpacing.sm),
                _HampersSection(hampers: feed.hampers),
                const SizedBox(height: GsSpacing.lg),
                const _PlusCta(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Top bar
// ───────────────────────────────────────────────────────────────────────────

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.address});

  /// Fallback used only if the user hasn't saved any address yet. Once a
  /// real address lands via [currentAddressProvider] this is ignored.
  final HomePillAddress address;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartControllerProvider).totalQuantity;
    // Live address wins; fixture is fallback so the screen still renders
    // before the user has saved anything.
    final saved = ref.watch(currentAddressProvider);
    final pill = saved != null
        ? HomePillAddress(
            shortLine: saved.label.isEmpty
                ? (saved.line1.isEmpty ? 'Pinned location' : saved.line1)
                : saved.label,
            longLine: saved.oneLine,
          )
        : address;
    return Container(
      decoration: const BoxDecoration(
        color: GsColors.canvas,
        border: Border(bottom: BorderSide(color: GsColors.line, width: 1.5)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: GsSpacing.lg,
        vertical: GsSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: _LocationPill(address: pill)),
          const SizedBox(width: GsSpacing.sm),
          _NotificationBellButton(
            onTap: () => context.push(GsRoutes.notifications),
          ),
          const SizedBox(width: GsSpacing.xs),
          _CartIconButton(
            count: cartCount,
            onTap: () => context.go(GsRoutes.cart),
          ),
        ],
      ),
    );
  }
}

class _LocationPill extends StatelessWidget {
  const _LocationPill({required this.address});
  final HomePillAddress address;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showAddressPickerSheet(context),
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.place, size: 18, color: GsColors.saffron),
            const SizedBox(width: 6),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          address.shortLine,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: GsColors.ink,
                            fontWeight: FontWeight.w900,
                            fontSize: GsType.md,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                        color: GsColors.ink2,
                      ),
                    ],
                  ),
                  Text(
                    address.longLine,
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
          ],
        ),
      ),
    );
  }
}

/// Bell with an unread-count badge. Watches
/// `unreadNotificationsCountProvider` so the dot animates in/out the
/// moment a notification is marked read.
class _NotificationBellButton extends ConsumerWidget {
  const _NotificationBellButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadNotificationsCountProvider);
    return Material(
      color: GsColors.canvas2,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(GsRadius.md),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const Icon(Icons.notifications_none,
                  color: GsColors.ink, size: 22),
              if (unread > 0)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 1),
                    constraints: const BoxConstraints(minWidth: 16),
                    decoration: BoxDecoration(
                      color: GsColors.saffron,
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: GsColors.canvas, width: 1.5),
                    ),
                    child: Text(
                      unread > 99 ? '99+' : '$unread',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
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

class _CartIconButton extends StatelessWidget {
  const _CartIconButton({required this.count, required this.onTap});
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas2,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(GsRadius.md),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const Icon(Icons.shopping_bag_outlined,
                  color: GsColors.ink, size: 22),
              if (count > 0)
                Positioned(
                  top: 4,
                  right: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: GsColors.saffron,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: GsColors.canvas, width: 1.5),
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
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Search bar
// ───────────────────────────────────────────────────────────────────────────

class _SearchBar extends ConsumerWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Material(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(GsRadius.lg),
          onTap: () {
            // Signal the Search tab to autofocus the input on arrival.
            ref.read(searchFocusRequestProvider.notifier).request();
            context.go(GsRoutes.browse);
          },
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(GsRadius.lg),
              border: Border.all(color: GsColors.line, width: 1.5),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: GsColors.ink2, size: 20),
                SizedBox(width: GsSpacing.sm),
                Expanded(
                  child: Text(
                    'Search dishes, makers, hampers…',
                    style: TextStyle(color: GsColors.ink3, fontSize: GsType.md),
                  ),
                ),
                Icon(Icons.mic, color: GsColors.saffron, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Festival hero banner
// ───────────────────────────────────────────────────────────────────────────

class _FestivalHeroBanner extends StatelessWidget {
  const _FestivalHeroBanner({required this.festival});
  final Festival festival;

  @override
  Widget build(BuildContext context) {
    final days = festival.daysFrom(DateTime.now());
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Container(
        padding: const EdgeInsets.all(GsSpacing.md),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [GsColors.saffronLight, Color(0xFFFFE2CC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(color: GsColors.saffron.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: GsColors.saffron,
                borderRadius: BorderRadius.circular(GsRadius.md),
              ),
              alignment: Alignment.center,
              child: Text(festival.emoji,
                  style: const TextStyle(fontSize: 30)),
            ),
            const SizedBox(width: GsSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '20% off ${festival.name} pre-orders',
                    style: const TextStyle(
                      color: GsColors.saffronDark,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Modaka, holige, karanji — book your home cook now, ready in ${formatDaysAway(days)}',
                    style: const TextStyle(
                      color: GsColors.ink2,
                      fontSize: GsType.sm,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: GsSpacing.sm),
            const Icon(Icons.chevron_right, color: GsColors.saffronDark),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Festival countdown carousel
// ───────────────────────────────────────────────────────────────────────────

class _FestivalCountdownCarousel extends StatelessWidget {
  const _FestivalCountdownCarousel({required this.festivals});
  final List<Festival> festivals;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
        itemCount: festivals.length,
        separatorBuilder: (_, _) => const SizedBox(width: GsSpacing.sm),
        itemBuilder: (_, i) => _FestivalCard(festival: festivals[i]),
      ),
    );
  }
}

class _FestivalCard extends StatelessWidget {
  const _FestivalCard({required this.festival});
  final Festival festival;

  @override
  Widget build(BuildContext context) {
    final days = festival.daysFrom(DateTime.now());
    final kicker = festival.kickerHex != null
        ? Color(int.parse('FF${festival.kickerHex}', radix: 16))
        : GsColors.saffron;
    return Container(
      width: 180,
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
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: kicker.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(festival.emoji,
                    style: const TextStyle(fontSize: 18)),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: kicker.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  formatDaysAway(days),
                  style: TextStyle(
                    color: kicker,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            festival.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${festival.itemCount} items in Sirsi',
            style: const TextStyle(
              color: GsColors.ink2,
              fontSize: GsType.sm,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Category chips row
// ───────────────────────────────────────────────────────────────────────────

class _CategoryChipsRow extends StatelessWidget {
  const _CategoryChipsRow({required this.categories});
  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: GsSpacing.sm),
        itemBuilder: (_, i) => _CategoryTile(category: categories[i]),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});
  final Category category;

  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${category.swatchHex}', radix: 16));
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: Container(
        width: 78,
        padding: const EdgeInsets.symmetric(vertical: GsSpacing.sm),
        decoration: BoxDecoration(
          color: swatch,
          borderRadius: BorderRadius.circular(GsRadius.lg),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(category.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                category.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.xs,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Featured makers
// ───────────────────────────────────────────────────────────────────────────

class _FeaturedMakersSection extends StatelessWidget {
  const _FeaturedMakersSection({required this.makers});
  final List<MakerCard> makers;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: GsSpacing.lg),
          child: Text(
            'Home cooks in Sirsi',
            style: TextStyle(
              color: GsColors.ink,
              fontSize: GsType.lg,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(height: GsSpacing.sm),
        const _MakerFilterRow(),
        const SizedBox(height: GsSpacing.md),
        for (final m in makers)
          Padding(
            padding: const EdgeInsets.only(
              left: GsSpacing.lg,
              right: GsSpacing.lg,
              bottom: GsSpacing.md,
            ),
            child: _MakerCardTile(maker: m),
          ),
      ],
    );
  }
}

class _MakerFilterRow extends StatelessWidget {
  const _MakerFilterRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
        children: const [
          _FilterChip(label: 'Filters', icon: Icons.tune),
          SizedBox(width: GsSpacing.sm),
          _FilterChip(label: 'Sort', icon: Icons.swap_vert),
          SizedBox(width: GsSpacing.sm),
          _FilterChip(label: 'Festival ready', active: true),
          SizedBox(width: GsSpacing.sm),
          _FilterChip(label: 'Within 2 km'),
          SizedBox(width: GsSpacing.sm),
          _FilterChip(label: 'Bestsellers'),
          SizedBox(width: GsSpacing.sm),
          _FilterChip(label: 'A+ Hygiene'),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.icon, this.active = false});
  final String label;
  final IconData? icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? GsColors.green : GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.xl),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(GsRadius.xl),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.xl),
            border: Border.all(
              color: active ? GsColors.green : GsColors.line,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: active ? Colors.white : GsColors.ink2,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  color: active ? Colors.white : GsColors.ink,
                  fontSize: GsType.sm,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (active) ...[
                const SizedBox(width: 4),
                const Icon(Icons.close, size: 14, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MakerCardTile extends StatelessWidget {
  const _MakerCardTile({required this.maker});
  final MakerCard maker;

  @override
  Widget build(BuildContext context) {
    final banner = Color(int.parse('FF${maker.bannerHex}', radix: 16));
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: () => context.push(GsRoutes.makerDetail(maker.id)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner area: emoji on swatch + offer badge + promoted + heart
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(GsRadius.lg),
                topRight: Radius.circular(GsRadius.lg),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(
                    color: banner,
                    child: Center(
                      child: Text(
                        maker.bannerEmoji,
                        style: const TextStyle(fontSize: 64),
                      ),
                    ),
                  ),
                  if (maker.promoted)
                    const Positioned(
                      top: 10,
                      left: 10,
                      child: _Pill(
                        label: 'PROMOTED',
                        fg: GsColors.ink2,
                        bg: Colors.white,
                      ),
                    ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.95),
                      shape: const CircleBorder(),
                      child: InkWell(
                        onTap: () {},
                        customBorder: const CircleBorder(),
                        child: const SizedBox(
                          width: 36,
                          height: 36,
                          child: Icon(Icons.favorite_border,
                              size: 18, color: GsColors.ink),
                        ),
                      ),
                    ),
                  ),
                  if (maker.offerPct != null)
                    Positioned(
                      bottom: 10,
                      left: 10,
                      right: 64,
                      child: _OfferBanner(
                        pct: maker.offerPct!,
                        label: maker.offerLabel ?? '',
                      ),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(GsSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        maker.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: GsColors.ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    if (maker.verified) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.verified,
                          size: 16, color: GsColors.green),
                    ],
                    const SizedBox(width: GsSpacing.sm),
                    _RatingPill(rating: maker.rating, reviews: maker.reviews),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  maker.speciality,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.place_outlined,
                        size: 14, color: GsColors.ink3),
                    const SizedBox(width: 2),
                    Text(
                      '${maker.locality} · ${formatDistanceKm(maker.distanceKm)}',
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Text('·',
                          style: TextStyle(color: GsColors.ink3)),
                    ),
                    const Icon(Icons.schedule,
                        size: 14, color: GsColors.ink3),
                    const SizedBox(width: 2),
                    Text(
                      'Ready in ${formatDaysAway(maker.leadTimeDays)}',
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                      ),
                    ),
                  ],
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

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.fg, required this.bg});
  final String label;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.6,
        ),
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
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: GsColors.green,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 12, color: Colors.white),
          const SizedBox(width: 2),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '($reviews)',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _OfferBanner extends StatelessWidget {
  const _OfferBanner({required this.pct, required this.label});
  final int pct;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E63E1), Color(0xFF0B3FA8)],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$pct% OFF',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
          if (label.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Text('·',
                  style: TextStyle(color: Colors.white, fontSize: 11)),
            ),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Sirsi Suraksha trust block
// ───────────────────────────────────────────────────────────────────────────

class _SirsiSurakshaBlock extends StatelessWidget {
  const _SirsiSurakshaBlock();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Container(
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
                    color: GsColors.saffron,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'SIRSI SURAKSHA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: GsSpacing.sm),
            const Text(
              'Your money, safe until your food arrives.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w900,
                height: 1.2,
              ),
            ),
            const SizedBox(height: GsSpacing.sm),
            Text(
              'Every payment held in escrow. Full refund in 24h if spoiled or '
              'late. KYC-verified makers only.',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
            const SizedBox(height: GsSpacing.md),
            Row(
              children: [
                const _AvatarStack(),
                const SizedBox(width: GsSpacing.sm),
                Flexible(
                  child: Text(
                    '4,800+ households trust us',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: GsType.sm,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack();

  @override
  Widget build(BuildContext context) {
    const colors = <Color>[
      GsColors.saffron,
      GsColors.brass,
      GsColors.greenMid,
    ];
    return SizedBox(
      width: 60,
      height: 24,
      child: Stack(
        children: [
          for (var i = 0; i < colors.length; i++)
            Positioned(
              left: i * 16,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: colors[i],
                  shape: BoxShape.circle,
                  border: Border.all(color: GsColors.ink, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Hampers grid (vertical cards)
// ───────────────────────────────────────────────────────────────────────────

class _HampersSection extends StatelessWidget {
  const _HampersSection({required this.hampers});
  final List<Hamper> hampers;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Column(
        children: [
          for (final h in hampers) ...[
            _HamperCard(hamper: h),
            const SizedBox(height: GsSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _HamperCard extends StatelessWidget {
  const _HamperCard({required this.hamper});
  final Hamper hamper;

  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${hamper.swatchHex}', radix: 16));
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(GsRadius.lg),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          padding: const EdgeInsets.all(GsSpacing.sm),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: swatch,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                alignment: Alignment.center,
                child:
                    Text(hamper.emoji, style: const TextStyle(fontSize: 38)),
              ),
              const SizedBox(width: GsSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hamper.tag != null)
                      _Pill(
                        label: hamper.tag!.toUpperCase(),
                        fg: GsColors.brassDark,
                        bg: GsColors.brassLight,
                      ),
                    if (hamper.tag != null) const SizedBox(height: 4),
                    Text(
                      hamper.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${hamper.itemCount} items · ${hamper.makerCount} makers',
                      style: const TextStyle(
                        color: GsColors.ink2,
                        fontSize: GsType.xs,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          formatRupees(hamper.priceInr),
                          style: const TextStyle(
                            color: GsColors.ink,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        if (hamper.oldPriceInr != null) ...[
                          const SizedBox(width: 6),
                          Text(
                            formatRupees(hamper.oldPriceInr!),
                            style: const TextStyle(
                              color: GsColors.ink3,
                              fontSize: GsType.sm,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 4),
                          if (hamper.discountPct != null)
                            Text(
                              '${hamper.discountPct}% off',
                              style: const TextStyle(
                                color: GsColors.veg,
                                fontSize: GsType.xs,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                        ],
                      ],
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
// Plus CTA
// ───────────────────────────────────────────────────────────────────────────

class _PlusCta extends StatelessWidget {
  const _PlusCta();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Container(
        padding: const EdgeInsets.all(GsSpacing.lg),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [GsColors.brassLight, GsColors.cream],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(color: GsColors.brass.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('✨', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: GsColors.brassDark,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'GHAR SE PLUS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: GsSpacing.sm),
            const Text(
              'Festival-ready, every time',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Free delivery on every order, early festival access, priority '
              'refunds, and exclusive maker hampers — for just ₹199 a year.',
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
            const SizedBox(height: GsSpacing.md),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.brassDark,
                minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              onPressed: () {},
              child: const Text('Join Plus · ₹199/year'),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Section label helper
// ───────────────────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, this.trailing});
  final String label;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: GsType.lg,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          if (trailing != null)
            Text(
              trailing!,
              style: const TextStyle(
                color: GsColors.saffron,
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
// Skeleton + error states
// ───────────────────────────────────────────────────────────────────────────

class _HomeSkeleton extends StatelessWidget {
  const _HomeSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget bone({double height = 16, double? width, EdgeInsets? margin}) {
      return Container(
        margin: margin,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: GsColors.canvas3,
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(GsSpacing.lg),
      children: [
        Row(
          children: [
            bone(height: 44, width: 200),
            const Spacer(),
            bone(height: 44, width: 44),
            const SizedBox(width: 8),
            bone(height: 44, width: 44),
          ],
        ),
        const SizedBox(height: GsSpacing.lg),
        bone(height: 52),
        const SizedBox(height: GsSpacing.lg),
        bone(height: 90),
        const SizedBox(height: GsSpacing.lg),
        bone(height: 132),
        const SizedBox(height: GsSpacing.lg),
        bone(height: 220),
        const SizedBox(height: GsSpacing.md),
        bone(height: 220),
      ],
    );
  }
}

class _HomeError extends StatelessWidget {
  const _HomeError({required this.error, required this.onRetry});
  final Object error;
  final VoidCallback onRetry;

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
              'Could not load home',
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
              style: const TextStyle(color: GsColors.ink2, fontSize: GsType.sm),
            ),
            const SizedBox(height: GsSpacing.md),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.green,
                minimumSize: const Size(160, GsSpacing.primaryTap),
              ),
              onPressed: onRetry,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
