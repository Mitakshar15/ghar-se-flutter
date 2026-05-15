import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/maker_order.dart';

abstract interface class MakerOrdersRepository {
  Future<List<MakerOrder>> fetchInbox();
  Future<MakerOrder> updateStatus(String id, MakerOrderStatus next);
}

class MockMakerOrdersRepository implements MakerOrdersRepository {
  MockMakerOrdersRepository();

  // Mutable so accept/reject persist within a session.
  final List<MakerOrder> _orders = List<MakerOrder>.from(mockMakerOrders);

  @override
  Future<List<MakerOrder>> fetchInbox() async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    // New orders first, then by due-by ascending. Closed orders trail.
    final open = _orders.where((o) => o.status.isOpen).toList()
      ..sort((a, b) {
        if (a.status == MakerOrderStatus.newOrder &&
            b.status != MakerOrderStatus.newOrder) {
          return -1;
        }
        if (b.status == MakerOrderStatus.newOrder &&
            a.status != MakerOrderStatus.newOrder) {
          return 1;
        }
        return a.dueBy.compareTo(b.dueBy);
      });
    final closed = _orders.where((o) => !o.status.isOpen).toList()
      ..sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return [...open, ...closed];
  }

  @override
  Future<MakerOrder> updateStatus(String id, MakerOrderStatus next) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    final idx = _orders.indexWhere((o) => o.id == id);
    if (idx == -1) {
      throw StateError('Unknown maker order: $id');
    }
    final updated = _orders[idx].copyWith(status: next);
    _orders[idx] = updated;
    return updated;
  }
}

class ApiMakerOrdersRepository implements MakerOrdersRepository {
  const ApiMakerOrdersRepository();
  @override
  Future<List<MakerOrder>> fetchInbox() =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<MakerOrder> updateStatus(String id, MakerOrderStatus next) =>
      throw UnimplementedError('Real API not wired yet.');
}

final makerOrdersRepositoryProvider =
    Provider<MakerOrdersRepository>((ref) {
  return Env.useMocks
      ? MockMakerOrdersRepository()
      : const ApiMakerOrdersRepository();
});

final makerInboxProvider = FutureProvider<List<MakerOrder>>((ref) async {
  return ref.watch(makerOrdersRepositoryProvider).fetchInbox();
});
