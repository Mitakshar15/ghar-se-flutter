import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/category.dart';
import 'package:gharse_mobile/domain/festival.dart';
import 'package:gharse_mobile/domain/hamper.dart';
import 'package:gharse_mobile/domain/home_pill_address.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/domain/maker_card.dart';

export 'package:gharse_mobile/domain/home_pill_address.dart';

/// HomeFeed — single aggregate bundle for the Home tab.
///
/// We fetch this as one round-trip rather than 5 parallel calls because:
///   1. Sirsi connections are flaky — fewer requests means fewer half-empty
///      screens during retries.
///   2. The mock and real backends compose this on the server anyway.
///
/// Order of fields here is the visual top-to-bottom order on the screen.
class HomeFeed {
  const HomeFeed({
    required this.address,
    required this.cartCount,
    required this.heroFestival,
    required this.festivals,
    required this.categories,
    required this.featuredMakers,
    required this.hampers,
    required this.trendingItems,
  });

  /// What we display in the location pill.
  final HomePillAddress address;

  /// Cart badge count — drives the cart icon in the top bar.
  final int cartCount;

  /// The festival to feature in the big saffron banner. Typically the
  /// nearest upcoming festival.
  final Festival? heroFestival;

  final List<Festival> festivals;
  final List<Category> categories;
  final List<MakerCard> featuredMakers;
  final List<Hamper> hampers;
  final List<Item> trendingItems;
}

// Single method today, but the repository will grow (favourites toggle,
// hero-banner override, festival deep-links). Keep the interface so the
// mock/api swap stays clean.
// ignore: one_member_abstracts
abstract interface class HomeRepository {
  Future<HomeFeed> fetchHomeFeed();
}

/// Mock implementation — assembles the bundle from fixtures with a small
/// artificial latency so the UI's loading state surfaces in dev.
class MockHomeRepository implements HomeRepository {
  const MockHomeRepository();

  @override
  Future<HomeFeed> fetchHomeFeed() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    // Pick the nearest upcoming festival as the hero. Falls back to the
    // first fixture if everything has passed (year-boundary safety net).
    final today = DateTime.now();
    final upcoming = mockFestivals
        .where((f) => f.daysFrom(today) >= 0)
        .toList()
      ..sort((a, b) => a.daysFrom(today).compareTo(b.daysFrom(today)));
    final hero = upcoming.isNotEmpty ? upcoming.first : mockFestivals.first;

    return HomeFeed(
      address: mockHomeAddress,
      cartCount: mockCartItemCount,
      heroFestival: hero,
      festivals: mockFestivals,
      categories: mockCategories,
      featuredMakers: mockFeaturedMakers,
      hampers: mockHampers,
      trendingItems: mockTrendingItems,
    );
  }
}

/// Real implementation — placeholder until the Spring Boot backend exists.
/// Will fetch `/api/v1/home/feed` and parse it into the same HomeFeed shape.
class ApiHomeRepository implements HomeRepository {
  const ApiHomeRepository();

  @override
  Future<HomeFeed> fetchHomeFeed() => throw UnimplementedError(
        'Real API not wired yet — flip USE_MOCKS to false once backend is live.',
      );
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return Env.useMocks ? const MockHomeRepository() : const ApiHomeRepository();
});

/// The feed provider the UI watches. Re-fetches on `ref.invalidate(...)`,
/// e.g. on pull-to-refresh.
final homeFeedProvider = FutureProvider<HomeFeed>((ref) async {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.fetchHomeFeed();
});
