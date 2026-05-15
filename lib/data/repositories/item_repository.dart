import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/item.dart';

class ItemNotFound implements Exception {
  const ItemNotFound(this.id);
  final String id;
  @override
  String toString() => 'ItemNotFound: $id';
}

/// Bundle returned by the detail endpoint so the screen has everything
/// it needs in one round-trip (the item + maker name for the chip + a
/// hint of related items).
class ItemDetail {
  const ItemDetail({
    required this.item,
    required this.makerName,
    required this.makerLocality,
    required this.makerRating,
    required this.makerVerified,
    required this.related,
  });

  final Item item;
  final String makerName;
  final String makerLocality;
  final double makerRating;
  final bool makerVerified;
  final List<Item> related;
}

// Single method today, but the repository will grow (favourites, "you may
// also like", review summary). Keep the interface so the mock/api swap
// stays clean.
// ignore: one_member_abstracts
abstract interface class ItemRepository {
  Future<ItemDetail> fetchItem(String id);
}

class MockItemRepository implements ItemRepository {
  const MockItemRepository();

  @override
  Future<ItemDetail> fetchItem(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    for (final entry in mockItemsByMaker.entries) {
      for (final item in entry.value) {
        if (item.id == id) {
          final makerId = entry.key;
          final profile = mockMakerProfiles[makerId];
          final siblings = entry.value.where((i) => i.id != id).toList();
          return ItemDetail(
            item: item,
            makerName: profile?.name ?? 'Unknown maker',
            makerLocality: profile?.locality ?? '',
            makerRating: profile?.rating ?? 0,
            makerVerified: profile?.verified ?? false,
            related: siblings,
          );
        }
      }
    }
    throw ItemNotFound(id);
  }
}

class ApiItemRepository implements ItemRepository {
  const ApiItemRepository();

  @override
  Future<ItemDetail> fetchItem(String id) =>
      throw UnimplementedError('Real API not wired yet.');
}

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  return Env.useMocks ? const MockItemRepository() : const ApiItemRepository();
});

// Inferred provider type is an internal Riverpod class — see
// maker_repository.dart for the same situation. Suppress here too.
// ignore: specify_nonobvious_property_types
final itemDetailProvider =
    FutureProvider.autoDispose.family<ItemDetail, String>((ref, id) async {
  return ref.watch(itemRepositoryProvider).fetchItem(id);
});
