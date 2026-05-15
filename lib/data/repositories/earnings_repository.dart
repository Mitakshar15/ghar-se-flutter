import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/earnings.dart';

// Single method today, but will grow (per-day breakdown, downloadable
// statement). Keep the interface so mock/api swap stays clean.
// ignore: one_member_abstracts
abstract interface class EarningsRepository {
  Future<EarningsOverview> fetchOverview();
}

class MockEarningsRepository implements EarningsRepository {
  const MockEarningsRepository();
  @override
  Future<EarningsOverview> fetchOverview() async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    return mockEarnings;
  }
}

class ApiEarningsRepository implements EarningsRepository {
  const ApiEarningsRepository();
  @override
  Future<EarningsOverview> fetchOverview() =>
      throw UnimplementedError('Real API not wired yet.');
}

final earningsRepositoryProvider = Provider<EarningsRepository>((ref) {
  return Env.useMocks
      ? const MockEarningsRepository()
      : const ApiEarningsRepository();
});

final earningsProvider = FutureProvider<EarningsOverview>((ref) async {
  return ref.watch(earningsRepositoryProvider).fetchOverview();
});
