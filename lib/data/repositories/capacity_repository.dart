import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/capacity.dart';

abstract interface class CapacityRepository {
  /// Returns the maker's per-day capacity for a single calendar month.
  /// Real API: GET /api/v1/maker/capacity?year=YYYY&month=MM
  Future<List<CapacityDay>> fetchMonth({
    required int year,
    required int month,
  });

  /// Capacity for a single day. Cheap lookup used by the Calendar tile.
  Future<CapacityDay> fetchDay(DateTime date);

  Future<CapacityDay> updateDay(CapacityDay day);
}

class MockCapacityRepository implements CapacityRepository {
  MockCapacityRepository();

  // Local mutable copy seeded from fixtures so updates stick within the
  // session. Keyed by YYYY-MM-DD.
  late final Map<String, CapacityDay> _state = {...mockCapacity};

  String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  CapacityDay _defaultFor(DateTime d) => CapacityDay(
        date: DateTime(d.year, d.month, d.day),
        maxOrders: 12,
        bookedOrders: 0,
      );

  @override
  Future<List<CapacityDay>> fetchMonth({
    required int year,
    required int month,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    final daysInMonth = DateTime(year, month + 1, 0).day;
    return [
      for (var d = 1; d <= daysInMonth; d++)
        _state[_key(DateTime(year, month, d))] ??
            _defaultFor(DateTime(year, month, d)),
    ];
  }

  @override
  Future<CapacityDay> fetchDay(DateTime date) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return _state[_key(date)] ?? _defaultFor(date);
  }

  @override
  Future<CapacityDay> updateDay(CapacityDay day) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _state[_key(day.date)] = day;
    return day;
  }
}

class ApiCapacityRepository implements CapacityRepository {
  const ApiCapacityRepository();

  @override
  Future<List<CapacityDay>> fetchMonth({
    required int year,
    required int month,
  }) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<CapacityDay> fetchDay(DateTime date) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<CapacityDay> updateDay(CapacityDay day) =>
      throw UnimplementedError('Real API not wired yet.');
}

final capacityRepositoryProvider = Provider<CapacityRepository>((ref) {
  return Env.useMocks
      ? MockCapacityRepository()
      : const ApiCapacityRepository();
});

/// Family-keyed month view. Key encodes year + month so switching months
/// gets a fresh cache slot.
// ignore: specify_nonobvious_property_types
final capacityMonthProvider = FutureProvider.autoDispose
    .family<List<CapacityDay>, ({int year, int month})>(
  (ref, key) async => ref
      .watch(capacityRepositoryProvider)
      .fetchMonth(year: key.year, month: key.month),
);
