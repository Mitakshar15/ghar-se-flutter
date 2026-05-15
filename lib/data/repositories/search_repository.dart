import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/festival.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/domain/maker_card.dart';

/// ItemSearchHit — an item plus its maker name, denormalised so the
/// search screen doesn't need a second lookup to render the row. Real
/// backend pre-joins this server-side.
class ItemSearchHit {
  const ItemSearchHit({required this.item, required this.makerName});
  final Item item;
  final String makerName;
}

/// SearchResults — grouped output for the Search screen.
class SearchResults {
  const SearchResults({
    this.items = const [],
    this.makers = const [],
    this.festivals = const [],
  });

  final List<ItemSearchHit> items;
  final List<MakerCard> makers;
  final List<Festival> festivals;

  bool get isEmpty =>
      items.isEmpty && makers.isEmpty && festivals.isEmpty;
  int get totalCount => items.length + makers.length + festivals.length;
}

// Single method today, but the search surface grows (autocomplete,
// recent-search sync, did-you-mean). Keep the interface clean.
// ignore: one_member_abstracts
abstract interface class SearchRepository {
  /// Real API: GET /api/v1/search?q=...&country=in
  Future<SearchResults> search(String query);
}

class MockSearchRepository implements SearchRepository {
  const MockSearchRepository();

  bool _matches(String haystack, String needle) =>
      haystack.toLowerCase().contains(needle);

  @override
  Future<SearchResults> search(String rawQuery) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) return const SearchResults();

    final hits = <ItemSearchHit>[];
    for (final entry in mockItemsByMaker.entries) {
      final makerName =
          mockMakerProfiles[entry.key]?.name ?? 'Unknown maker';
      for (final i in entry.value) {
        if (i.paused) continue;
        if (_matches(i.name, query) ||
            i.tags.any((t) => _matches(t, query))) {
          hits.add(ItemSearchHit(item: i, makerName: makerName));
        }
      }
    }

    final makers = mockFeaturedMakers.where((m) {
      if (_matches(m.name, query)) return true;
      if (_matches(m.owner, query)) return true;
      if (_matches(m.speciality, query)) return true;
      if (_matches(m.locality, query)) return true;
      return false;
    }).toList();

    final festivals =
        mockFestivals.where((f) => _matches(f.name, query)).toList();

    return SearchResults(
      items: hits,
      makers: makers,
      festivals: festivals,
    );
  }
}

class ApiSearchRepository implements SearchRepository {
  const ApiSearchRepository();

  @override
  Future<SearchResults> search(String query) =>
      throw UnimplementedError('Real API not wired yet.');
}

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return Env.useMocks
      ? const MockSearchRepository()
      : const ApiSearchRepository();
});
