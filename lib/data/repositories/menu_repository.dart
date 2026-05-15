import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/item.dart';

/// MenuRepository — the *maker's* own menu (their items), distinct from
/// the buyer-side `itemRepository.fetchItem(id)` (which is read-only per
/// listing).
///
/// The maker can: list their items, toggle pause/active, edit price and
/// lead time. They cannot edit other makers' items.
abstract interface class MenuRepository {
  Future<List<Item>> fetchMyMenu(String makerId);
  Future<Item> update(Item item);
  Future<Item> togglePause(String itemId);
}

class MockMenuRepository implements MenuRepository {
  MockMenuRepository();

  // Working copy keyed by maker id, mutable.
  late final Map<String, List<Item>> _menu = {
    for (final entry in mockItemsByMaker.entries)
      entry.key: List<Item>.from(entry.value),
  };

  @override
  Future<List<Item>> fetchMyMenu(String makerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List<Item>.unmodifiable(_menu[makerId] ?? const <Item>[]);
  }

  @override
  Future<Item> update(Item item) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    final list = _menu[item.makerId];
    if (list == null) throw StateError('No menu for maker ${item.makerId}');
    final idx = list.indexWhere((i) => i.id == item.id);
    if (idx == -1) throw StateError('Unknown item: ${item.id}');
    list[idx] = item;
    return item;
  }

  @override
  Future<Item> togglePause(String itemId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final list in _menu.values) {
      final idx = list.indexWhere((i) => i.id == itemId);
      if (idx != -1) {
        final cur = list[idx];
        final flipped = Item(
          id: cur.id,
          makerId: cur.makerId,
          name: cur.name,
          priceInr: cur.priceInr,
          unitLabel: cur.unitLabel,
          leadTimeDays: cur.leadTimeDays,
          emoji: cur.emoji,
          swatchHex: cur.swatchHex,
          veg: cur.veg,
          soldThisMonth: cur.soldThisMonth,
          paused: !cur.paused,
          tags: cur.tags,
        );
        list[idx] = flipped;
        return flipped;
      }
    }
    throw StateError('Unknown item: $itemId');
  }
}

class ApiMenuRepository implements MenuRepository {
  const ApiMenuRepository();
  @override
  Future<List<Item>> fetchMyMenu(String makerId) =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<Item> update(Item item) =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<Item> togglePause(String itemId) =>
      throw UnimplementedError('Real API not wired yet.');
}

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return Env.useMocks ? MockMenuRepository() : const ApiMenuRepository();
});

// Sushma's maker id 'm1' — the post-login maker. Real backend will read
// the authenticated user's makerId server-side; mock-side we lock to m1.
const sushmaMakerId = 'm1';

final myMenuProvider = FutureProvider<List<Item>>((ref) async {
  return ref.watch(menuRepositoryProvider).fetchMyMenu(sushmaMakerId);
});
