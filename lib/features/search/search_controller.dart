import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/data/repositories/search_repository.dart';

export 'package:gharse_mobile/data/repositories/search_repository.dart'
    show SearchResults;

class SearchState {
  const SearchState({
    this.query = '',
    this.recents = const [],
  });

  final String query;
  final List<String> recents;

  bool get hasQuery => query.trim().isNotEmpty;

  SearchState copyWith({String? query, List<String>? recents}) =>
      SearchState(
        query: query ?? this.query,
        recents: recents ?? this.recents,
      );
}

class SearchController extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState(
        // Seed so the Recent row isn't empty on first visit. Real
        // persistence to shared_preferences lands later.
        recents: ['Karanji', 'Mango pickle'],
      );

  void setQuery(String q) => state = state.copyWith(query: q);

  void clearQuery() => state = state.copyWith(query: '');

  void recordRecent(String term) {
    final trimmed = term.trim();
    if (trimmed.isEmpty) return;
    final next = [
      trimmed,
      ...state.recents.where(
        (r) => r.toLowerCase() != trimmed.toLowerCase(),
      ),
    ].take(8).toList();
    state = state.copyWith(recents: next);
  }

  void removeRecent(String term) {
    state = state.copyWith(
      recents: state.recents
          .where((r) => r.toLowerCase() != term.toLowerCase())
          .toList(),
    );
  }

  void clearRecents() => state = state.copyWith(recents: const []);
}

final searchControllerProvider =
    NotifierProvider<SearchController, SearchState>(SearchController.new);

/// Bump this counter when navigating into the Search tab and you want the
/// input auto-focused on arrival. SearchScreen ref.listens — on every
/// change it pops the keyboard. Simple, debounce-free, idempotent.
class _FocusRequestController extends Notifier<int> {
  @override
  int build() => 0;
  void request() => state++;
}

final searchFocusRequestProvider =
    NotifierProvider<_FocusRequestController, int>(_FocusRequestController.new);

/// Derived results provider — defers to SearchRepository (mock vs api).
/// FutureProvider so flips back to loading while the new query resolves.
final searchResultsProvider = FutureProvider<SearchResults>((ref) async {
  final query = ref.watch(searchControllerProvider).query;
  if (query.trim().isEmpty) return const SearchResults();
  return ref.watch(searchRepositoryProvider).search(query);
});
