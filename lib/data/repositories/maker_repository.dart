import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/domain/maker_profile.dart';
import 'package:gharse_mobile/domain/review.dart';

class MakerNotFound implements Exception {
  const MakerNotFound(this.id);
  final String id;
  @override
  String toString() => 'MakerNotFound: $id';
}

abstract interface class MakerRepository {
  Future<MakerProfile> fetchMaker(String id);
  Future<List<Item>> fetchMakerItems(String id);
  Future<List<Review>> fetchMakerReviews(String id);
}

class MockMakerRepository implements MakerRepository {
  const MockMakerRepository();

  @override
  Future<MakerProfile> fetchMaker(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final profile = mockMakerProfiles[id];
    if (profile == null) throw MakerNotFound(id);
    return profile;
  }

  @override
  Future<List<Item>> fetchMakerItems(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return mockItemsByMaker[id] ?? const <Item>[];
  }

  @override
  Future<List<Review>> fetchMakerReviews(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return mockReviewsByMaker[id] ?? const <Review>[];
  }
}

class ApiMakerRepository implements MakerRepository {
  const ApiMakerRepository();

  @override
  Future<MakerProfile> fetchMaker(String id) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<List<Item>> fetchMakerItems(String id) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<List<Review>> fetchMakerReviews(String id) =>
      throw UnimplementedError('Real API not wired yet.');
}

final makerRepositoryProvider = Provider<MakerRepository>((ref) {
  return Env.useMocks ? const MockMakerRepository() : const ApiMakerRepository();
});

// Family-keyed providers: one cache slot per maker id so multiple detail
// screens don't fight each other. AutoDispose so we don't hold profile +
// items + reviews forever once the screen is popped.
//
// The inferred type is an internal Riverpod class not exported by
// flutter_riverpod, so we let inference do the work and suppress the
// "specify type" lint for this file only.
// ignore_for_file: specify_nonobvious_property_types

final makerProvider =
    FutureProvider.autoDispose.family<MakerProfile, String>((ref, id) async {
  return ref.watch(makerRepositoryProvider).fetchMaker(id);
});

final makerItemsProvider =
    FutureProvider.autoDispose.family<List<Item>, String>((ref, id) async {
  return ref.watch(makerRepositoryProvider).fetchMakerItems(id);
});

final makerReviewsProvider =
    FutureProvider.autoDispose.family<List<Review>, String>((ref, id) async {
  return ref.watch(makerRepositoryProvider).fetchMakerReviews(id);
});
