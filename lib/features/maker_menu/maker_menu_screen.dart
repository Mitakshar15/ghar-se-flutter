import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/menu_repository.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/utils/format.dart';

/// MakerMenuScreen — list of the maker's own items with pause toggles.
class MakerMenuScreen extends ConsumerWidget {
  const MakerMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = ref.watch(myMenuProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Your menu',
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
      body: menu.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: GsColors.green)),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (items) => RefreshIndicator(
          color: GsColors.green,
          onRefresh: () async {
            ref.invalidate(myMenuProvider);
            await ref.read(myMenuProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.only(top: 4, bottom: 100),
            children: [
              _SummaryStrip(items: items),
              ...items.map((i) => _MenuRow(item: i)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: GsColors.green,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add item',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Adding new items lands in Phase 6b — '
                'with FSSAI-compliant photo upload.',
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({required this.items});
  final List<Item> items;
  @override
  Widget build(BuildContext context) {
    final active = items.where((i) => !i.paused).length;
    final paused = items.where((i) => i.paused).length;
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: GsSpacing.sm),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  '$active',
                  style: const TextStyle(
                    color: GsColors.green,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Live items',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1, height: 36, color: GsColors.lineSoft),
          Expanded(
            child: Column(
              children: [
                Text(
                  '$paused',
                  style: const TextStyle(
                    color: GsColors.ink3,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Paused',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1, height: 36, color: GsColors.lineSoft),
          Expanded(
            child: Column(
              children: [
                Text(
                  '${items.fold<int>(0, (s, i) => s + i.soldThisMonth)}',
                  style: const TextStyle(
                    color: GsColors.saffronDark,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Sold this month',
                  style: TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                    fontWeight: FontWeight.w800,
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

class _MenuRow extends ConsumerWidget {
  const _MenuRow({required this.item});
  final Item item;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final swatch = Color(int.parse('FF${item.swatchHex}', radix: 16));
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
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: swatch,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(item.emoji, style: const TextStyle(fontSize: 32)),
                if (item.paused)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(GsRadius.md),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: item.paused
                              ? GsColors.ink3
                              : GsColors.ink,
                          fontSize: GsType.md,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Switch.adaptive(
                      value: !item.paused,
                      activeThumbColor: GsColors.green,
                      onChanged: (_) async {
                        await ref
                            .read(menuRepositoryProvider)
                            .togglePause(item.id);
                        ref.invalidate(myMenuProvider);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatRupees(item.priceInr)} ${item.unitLabel} · '
                  'Ready in ${formatDaysAway(item.leadTimeDays)}',
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.xs,
                  ),
                ),
                if (item.soldThisMonth > 0) ...[
                  const SizedBox(height: 2),
                  Text(
                    '${item.soldThisMonth} sold this month',
                    style: const TextStyle(
                      color: GsColors.saffronDark,
                      fontSize: GsType.xs,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
