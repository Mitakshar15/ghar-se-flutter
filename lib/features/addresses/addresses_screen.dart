import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:go_router/go_router.dart';

/// AddressesScreen — manage saved delivery destinations.
class AddressesScreen extends ConsumerWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addresses = ref.watch(addressesProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          // If we were reached via `context.go` (post-save from the map
          // picker → editor → here), the stack is empty and pop is a
          // no-op. Fall back to the Account tab so the user is never
          // stranded.
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.account),
        ),
        title: const Text(
          'Saved addresses',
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
      body: addresses.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: GsColors.green),
        ),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (list) => list.isEmpty
            ? const _EmptyState()
            : ListView.builder(
                padding: const EdgeInsets.only(top: 4, bottom: 100),
                itemCount: list.length,
                itemBuilder: (_, i) => _AddressTile(
                  address: list[i],
                  onEdit: () => context
                      .push('${GsRoutes.addresses}/${list[i].id}/edit'),
                  onDelete: () =>
                      _confirmDelete(context, ref, list[i].id),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: GsColors.green,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add new',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        onPressed: () => _showAddSheet(context),
      ),
    );
  }

  Future<void> _showAddSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: GsColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(GsRadius.xl)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: GsSpacing.lg, vertical: GsSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add a new address',
                style: TextStyle(
                  color: GsColors.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: GsSpacing.md),
              _AddOptionTile(
                icon: Icons.map_outlined,
                title: 'Pick on map',
                sub: 'Drop a pin on your house — most accurate',
                onTap: () {
                  Navigator.of(ctx).pop();
                  unawaited(context.push(GsRoutes.pickOnMap));
                },
              ),
              const SizedBox(height: GsSpacing.sm),
              _AddOptionTile(
                icon: Icons.near_me,
                title: 'Use current location',
                sub: 'Lets us read your GPS once and save it',
                onTap: () async {
                  Navigator.of(ctx).pop();
                  await _useCurrentLocationFromList(context);
                },
              ),
              const SizedBox(height: GsSpacing.sm),
              _AddOptionTile(
                icon: Icons.edit_outlined,
                title: 'Type address manually',
                sub: "We'll look up the pin from what you type",
                onTap: () {
                  Navigator.of(ctx).pop();
                  unawaited(context.push(GsRoutes.addAddress));
                },
              ),
              const SizedBox(height: GsSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _useCurrentLocationFromList(BuildContext context) async {
    // We don't wire the LocationService here directly because this widget
    // is stateless — kick the user to the map picker instead, which has
    // a "my location" button. Same outcome, less duplicated state.
    await context.push(GsRoutes.pickOnMap);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this address?'),
        content: const Text('You can add it back any time.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: GsColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok ?? false) {
      await ref.read(addressRepositoryProvider).delete(id);
      ref.invalidate(addressesProvider);
    }
  }
}

class _AddOptionTile extends StatelessWidget {
  const _AddOptionTile({
    required this.icon,
    required this.title,
    required this.sub,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas,
      borderRadius: BorderRadius.circular(GsRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(GsSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            border: Border.all(color: GsColors.line, width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: GsColors.greenLight,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: GsColors.green, size: 22),
              ),
              const SizedBox(width: GsSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: GsColors.ink,
                        fontSize: GsType.md,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sub,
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
    );
  }
}

class _AddressTile extends StatelessWidget {
  const _AddressTile({
    required this.address,
    required this.onEdit,
    required this.onDelete,
  });
  final Address address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final icon = switch (address.iconName) {
      'home' => Icons.home_outlined,
      'heart' => Icons.favorite_border,
      'work' => Icons.work_outline,
      _ => Icons.place_outlined,
    };
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: GsColors.greenLight,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: GsColors.green, size: 22),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address.label,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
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
                if (address.landmark.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    address.landmark,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: GsColors.ink3,
                      fontSize: GsType.xs,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: GsColors.ink2),
            onSelected: (v) {
              if (v == 'edit') onEdit();
              if (v == 'delete') onDelete();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete',
                  style: TextStyle(color: GsColors.danger),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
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
              child: const Icon(Icons.place_outlined,
                  color: GsColors.green, size: 36),
            ),
            const SizedBox(height: GsSpacing.lg),
            const Text(
              'No saved addresses',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Add an address so checkout is one tap.',
              style: TextStyle(color: GsColors.ink2),
            ),
          ],
        ),
      ),
    );
  }
}
