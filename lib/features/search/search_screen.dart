import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/home_repository.dart';
import 'package:gharse_mobile/data/repositories/search_repository.dart';
import 'package:gharse_mobile/domain/category.dart' as gs;
import 'package:gharse_mobile/domain/festival.dart';
import 'package:gharse_mobile/domain/maker_card.dart';
import 'package:gharse_mobile/features/search/search_controller.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// SearchScreen — buyer's Search/Browse tab.
///
/// Two states:
///   - **Empty**: trending pills, category grid, festival shortcut, top makers.
///   - **Results**: filtered items list + maker chips + festival shortcuts.
///
/// A future phase wires location/map suggestions in (the founder asked us
/// to defer that — the screen is structured so a "Near me" pill can drop
/// into the trending row without restructuring).
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  int _lastFocusTick = 0;

  @override
  void initState() {
    super.initState();
    // First-visit handling: the counter may already have been bumped
    // by Home's search bar BEFORE this screen mounted. `ref.listen`
    // only fires on subsequent changes, so we'd miss the initial
    // bump. Read the current value after first frame and pop the
    // keyboard if the counter is non-zero.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tick = ref.read(searchFocusRequestProvider);
      if (tick > _lastFocusTick) {
        _lastFocusTick = tick;
        _focus.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit(String term) {
    final trimmed = term.trim();
    if (trimmed.isEmpty) return;
    ref.read(searchControllerProvider.notifier)
      ..setQuery(trimmed)
      ..recordRecent(trimmed);
    _controller.text = trimmed;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: trimmed.length),
    );
    _focus.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    // Pop the keyboard whenever the request-counter ticks (e.g. user
    // tapped the Home search bar a second/third time after first visit).
    // Initial-visit case is handled in initState.
    ref.listen<int>(searchFocusRequestProvider, (_, next) {
      if (next > _lastFocusTick) {
        _lastFocusTick = next;
        _focus.requestFocus();
      }
    });

    final state = ref.watch(searchControllerProvider);
    final results = ref.watch(searchResultsProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _SearchBar(
              controller: _controller,
              focusNode: _focus,
              onChanged: (v) =>
                  ref.read(searchControllerProvider.notifier).setQuery(v),
              onSubmitted: _submit,
              onClear: () {
                _controller.clear();
                ref.read(searchControllerProvider.notifier).clearQuery();
              },
              hasText: state.hasQuery,
            ),
            Expanded(
              child: state.hasQuery
                  ? results.when(
                      loading: () => const Center(
                        child: CircularProgressIndicator(
                          color: GsColors.green,
                        ),
                      ),
                      error: (e, _) =>
                          Center(child: Text('Search failed: $e')),
                      data: (r) =>
                          _ResultsBody(query: state.query, results: r),
                    )
                  : _SuggestionsBody(
                      recents: state.recents,
                      onPickTerm: _submit,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Search bar
// ───────────────────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    required this.hasText,
  });
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;
  final bool hasText;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: GsColors.canvas,
        border:
            Border(bottom: BorderSide(color: GsColors.line, width: 1.5)),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
        decoration: BoxDecoration(
          color: GsColors.canvas2,
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(color: GsColors.line, width: 1.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: GsColors.ink2, size: 22),
            const SizedBox(width: GsSpacing.sm),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                textInputAction: TextInputAction.search,
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.md,
                  fontWeight: FontWeight.w700,
                ),
                decoration: const InputDecoration(
                  hintText: 'Search dishes, makers, festivals…',
                  hintStyle: TextStyle(
                    color: GsColors.ink3,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w500,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                  isDense: true,
                ),
                onChanged: onChanged,
                onSubmitted: onSubmitted,
              ),
            ),
            if (hasText)
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
                icon: const Icon(Icons.close, color: GsColors.ink2),
                onPressed: onClear,
              )
            else
              const Icon(Icons.mic, color: GsColors.saffron, size: 22),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Suggestions body (empty / no-query state)
// ───────────────────────────────────────────────────────────────────────────

class _SuggestionsBody extends ConsumerWidget {
  const _SuggestionsBody({
    required this.recents,
    required this.onPickTerm,
  });
  final List<String> recents;
  final ValueChanged<String> onPickTerm;

  static const _trending = <String>[
    'Karanji',
    'Bilona ghee',
    'Mango pickle',
    'Holige',
    'Sambar powder',
    'Modaka',
    'Chakli',
    'Rava laddu',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.only(top: GsSpacing.md, bottom: 96),
      children: [
        if (recents.isNotEmpty) ...[
          _SectionHeader(
            label: 'Recent',
            trailing: 'Clear',
            onTrailing: () =>
                ref.read(searchControllerProvider.notifier).clearRecents(),
          ),
          _ChipsWrap(
            terms: recents,
            icon: Icons.history,
            onTap: onPickTerm,
            onRemove: (t) =>
                ref.read(searchControllerProvider.notifier).removeRecent(t),
          ),
          const SizedBox(height: GsSpacing.md),
        ],
        const _SectionHeader(label: 'Trending in Sirsi'),
        _ChipsWrap(
          terms: _trending,
          icon: Icons.trending_up,
          accent: GsColors.saffron,
          onTap: onPickTerm,
        ),
        const SizedBox(height: GsSpacing.md),
        const _SectionHeader(label: 'Browse by category'),
        const _CategoryGrid(),
        const SizedBox(height: GsSpacing.md),
        const _FestivalBanner(),
        const SizedBox(height: GsSpacing.md),
        const _SectionHeader(label: 'Top makers near you'),
        const _MakersRow(),
        const SizedBox(height: GsSpacing.md),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.label,
    this.trailing,
    this.onTrailing,
  });
  final String label;
  final String? trailing;
  final VoidCallback? onTrailing;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.sm),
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
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: GsColors.saffron,
                padding: EdgeInsets.zero,
                minimumSize: const Size(40, 32),
                textStyle: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w900),
              ),
              onPressed: onTrailing,
              child: Text(trailing!.toUpperCase()),
            ),
        ],
      ),
    );
  }
}

class _ChipsWrap extends StatelessWidget {
  const _ChipsWrap({
    required this.terms,
    required this.icon,
    required this.onTap,
    this.onRemove,
    this.accent,
  });
  final List<String> terms;
  final IconData icon;
  final ValueChanged<String> onTap;
  final ValueChanged<String>? onRemove;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final fg = accent ?? GsColors.ink;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final t in terms)
            Material(
              color: GsColors.canvas,
              borderRadius: BorderRadius.circular(GsRadius.xl),
              child: InkWell(
                borderRadius: BorderRadius.circular(GsRadius.xl),
                onTap: () => onTap(t),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(GsRadius.xl),
                    border: Border.all(color: GsColors.line, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 14, color: fg),
                      const SizedBox(width: 4),
                      Text(
                        t,
                        style: TextStyle(
                          color: fg,
                          fontSize: GsType.sm,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (onRemove != null) ...[
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => onRemove!(t),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: GsColors.ink3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Category grid (3 columns)
// ───────────────────────────────────────────────────────────────────────────

class _CategoryGrid extends ConsumerWidget {
  const _CategoryGrid();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories =
        ref.watch(homeFeedProvider).value?.categories ?? const [];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: GsSpacing.sm,
          crossAxisSpacing: GsSpacing.sm,
        ),
        itemCount: categories.length,
        itemBuilder: (_, i) => _CategoryTile(category: categories[i]),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});
  final gs.Category category;
  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${category.swatchHex}', radix: 16));
    return Material(
      color: swatch,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${category.label} grid coming soon'),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(GsSpacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(category.emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 4),
              Text(
                category.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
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
// Festival shortcut banner
// ───────────────────────────────────────────────────────────────────────────

class _FestivalBanner extends ConsumerWidget {
  const _FestivalBanner();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final festival = ref.watch(homeFeedProvider).value?.heroFestival;
    if (festival == null) return const SizedBox.shrink();
    final days = festival.daysFrom(DateTime.now());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Container(
        padding: const EdgeInsets.all(GsSpacing.lg),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [GsColors.saffron, GsColors.saffronDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(GsRadius.xl),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'PRE-ORDERS OPEN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: GsSpacing.sm),
                  Text(
                    '${festival.name}\nfestival kitchen',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Modaka, holige, karanji — book now, ready in '
                    '${formatDaysAway(days)}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: GsType.xs,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: GsSpacing.sm),
            Column(
              children: [
                Text(
                  festival.emoji,
                  style: const TextStyle(fontSize: 44),
                ),
                const SizedBox(height: GsSpacing.sm),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: GsColors.saffronDark,
                    minimumSize: const Size(100, 36),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12),
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w900),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Festival kitchen lands in Phase 7'),
                      ),
                    );
                  },
                  child: const Text('Browse'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Top makers row
// ───────────────────────────────────────────────────────────────────────────

class _MakersRow extends ConsumerWidget {
  const _MakersRow();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final makers =
        ref.watch(homeFeedProvider).value?.featuredMakers ?? const [];
    return SizedBox(
      height: 168,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
        itemCount: makers.length,
        separatorBuilder: (_, _) => const SizedBox(width: GsSpacing.sm),
        itemBuilder: (_, i) => _MakerThumb(maker: makers[i]),
      ),
    );
  }
}

class _MakerThumb extends StatelessWidget {
  const _MakerThumb({required this.maker});
  final MakerCard maker;
  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${maker.bannerHex}', radix: 16));
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(GsRadius.lg),
        onTap: () => context.push(GsRoutes.makerDetail(maker.id)),
        child: Container(
          width: 150,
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
                  height: 88,
                  child: ColoredBox(
                    color: swatch,
                    child: Center(
                      child: Text(
                        maker.bannerEmoji,
                        style: const TextStyle(fontSize: 48),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(GsSpacing.sm),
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
                              fontSize: GsType.sm,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (maker.verified) ...[
                          const SizedBox(width: 2),
                          const Icon(Icons.verified,
                              size: 12, color: GsColors.green),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 11, color: GsColors.brassDark),
                        const SizedBox(width: 2),
                        Text(
                          maker.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: GsColors.ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '· ${maker.locality}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: GsColors.ink2,
                              fontSize: 10,
                            ),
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

// ───────────────────────────────────────────────────────────────────────────
// Results body
// ───────────────────────────────────────────────────────────────────────────

class _ResultsBody extends StatelessWidget {
  const _ResultsBody({required this.query, required this.results});
  final String query;
  final SearchResults results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return _NoResults(query: query);
    }
    return ListView(
      padding: const EdgeInsets.only(top: GsSpacing.sm, bottom: 96),
      children: [
        _ResultsHeader(count: results.totalCount, query: query),
        if (results.makers.isNotEmpty) ...[
          const _MiniSectionLabel('Makers'),
          for (final m in results.makers) _MakerResultRow(maker: m),
          const SizedBox(height: GsSpacing.sm),
        ],
        if (results.items.isNotEmpty) ...[
          const _MiniSectionLabel('Dishes & products'),
          for (final hit in results.items) _ItemResultRow(hit: hit),
          const SizedBox(height: GsSpacing.sm),
        ],
        if (results.festivals.isNotEmpty) ...[
          const _MiniSectionLabel('Festivals'),
          for (final f in results.festivals) _FestivalResultRow(festival: f),
        ],
      ],
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({required this.count, required this.query});
  final int count;
  final String query;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.sm, GsSpacing.lg, GsSpacing.sm),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            color: GsColors.ink2,
            fontSize: GsType.sm,
            fontWeight: FontWeight.w700,
          ),
          children: [
            TextSpan(text: '$count results for '),
            TextSpan(
              text: '"$query"',
              style: const TextStyle(
                color: GsColors.ink,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniSectionLabel extends StatelessWidget {
  const _MiniSectionLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.sm, GsSpacing.lg, 4),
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

class _MakerResultRow extends StatelessWidget {
  const _MakerResultRow({required this.maker});
  final MakerCard maker;
  @override
  Widget build(BuildContext context) {
    final swatch = Color(int.parse('FF${maker.bannerHex}', radix: 16));
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 4),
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
          onTap: () => context.push(GsRoutes.makerDetail(maker.id)),
          child: Padding(
            padding: const EdgeInsets.all(GsSpacing.sm),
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
                  child: Text(
                    maker.bannerEmoji,
                    style: const TextStyle(fontSize: 30),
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
                              maker.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: GsColors.ink,
                                fontSize: GsType.md,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          if (maker.verified) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.verified,
                                size: 14, color: GsColors.green),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        maker.speciality,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: GsColors.ink2,
                          fontSize: GsType.xs,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              size: 12, color: GsColors.brassDark),
                          const SizedBox(width: 2),
                          Text(
                            '${maker.rating.toStringAsFixed(1)} · '
                            '${maker.locality} · '
                            '${formatDistanceKm(maker.distanceKm)}',
                            style: const TextStyle(
                              color: GsColors.ink2,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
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

class _ItemResultRow extends StatelessWidget {
  const _ItemResultRow({required this.hit});
  final ItemSearchHit hit;
  @override
  Widget build(BuildContext context) {
    final item = hit.item;
    final makerName = hit.makerName;
    final swatch = Color(int.parse('FF${item.swatchHex}', radix: 16));
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 4),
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
          onTap: () => context.push(GsRoutes.itemDetail(item.id)),
          child: Padding(
            padding: const EdgeInsets.all(GsSpacing.sm),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: swatch,
                    borderRadius: BorderRadius.circular(GsRadius.md),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.emoji,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
                const SizedBox(width: GsSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (item.veg) ...[
                            const _VegDot(),
                            const SizedBox(width: 4),
                          ],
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
                      const SizedBox(height: 2),
                      Text(
                        '$makerName · Ready in '
                        '${formatDaysAway(item.leadTimeDays)}',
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
                const Icon(Icons.chevron_right, color: GsColors.ink3),
              ],
            ),
          ),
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

class _FestivalResultRow extends StatelessWidget {
  const _FestivalResultRow({required this.festival});
  final Festival festival;
  @override
  Widget build(BuildContext context) {
    final days = festival.daysFrom(DateTime.now());
    final kicker = festival.kickerHex != null
        ? Color(int.parse('FF${festival.kickerHex}', radix: 16))
        : GsColors.saffron;
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 4),
      padding: const EdgeInsets.all(GsSpacing.sm),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: kicker.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: Text(festival.emoji,
                style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  festival.name,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${festival.itemCount} items · in '
                  '${formatDaysAway(days)}',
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
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({required this.query});
  final String query;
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
                color: GsColors.canvas3,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.search_off,
                  color: GsColors.ink3, size: 36),
            ),
            const SizedBox(height: GsSpacing.lg),
            Text.rich(
              TextSpan(
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                children: [
                  const TextSpan(text: 'Nothing for '),
                  TextSpan(
                    text: '"$query"',
                    style: const TextStyle(
                      color: GsColors.saffron,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            const Text(
              "Try a maker's name, a dish, or a festival. "
              'Sirsi makers add new items every week.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
