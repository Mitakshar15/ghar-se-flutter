import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/failure.dart';
import 'package:gharse_mobile/domain/notification.dart';

abstract interface class NotificationsRepository {
  Future<List<AppNotification>> fetchAll();
  Future<void> markRead(String id);
  Future<void> markAllRead();
  Future<void> dismiss(String id);
}

class MockNotificationsRepository implements NotificationsRepository {
  MockNotificationsRepository();

  /// Mutable copy seeded from fixtures so mark-read / dismiss survive
  /// within a single session.
  late final List<AppNotification> _items =
      List<AppNotification>.from(mockNotifications);

  @override
  Future<List<AppNotification>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    // Most recent first.
    final sorted = [..._items]
      ..sort((a, b) => b.sentAt.compareTo(a.sentAt));
    return sorted;
  }

  @override
  Future<void> markRead(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    final idx = _items.indexWhere((n) => n.id == id);
    if (idx == -1) throw NotFoundFailure('Notification $id');
    _items[idx] = _items[idx].copyWith(read: true);
  }

  @override
  Future<void> markAllRead() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (var i = 0; i < _items.length; i++) {
      if (!_items[i].read) _items[i] = _items[i].copyWith(read: true);
    }
  }

  @override
  Future<void> dismiss(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    _items.removeWhere((n) => n.id == id);
  }
}

class ApiNotificationsRepository implements NotificationsRepository {
  const ApiNotificationsRepository();
  @override
  Future<List<AppNotification>> fetchAll() =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<void> markRead(String id) =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<void> markAllRead() =>
      throw UnimplementedError('Real API not wired yet.');
  @override
  Future<void> dismiss(String id) =>
      throw UnimplementedError('Real API not wired yet.');
}

final notificationsRepositoryProvider =
    Provider<NotificationsRepository>((ref) {
  return Env.useMocks
      ? MockNotificationsRepository()
      : const ApiNotificationsRepository();
});

final notificationsProvider =
    FutureProvider<List<AppNotification>>((ref) async {
  return ref.watch(notificationsRepositoryProvider).fetchAll();
});

/// Unread count — used by the Home top-bar bell badge. Derived from the
/// list so the badge updates the moment a row is marked read or
/// dismissed.
final unreadNotificationsCountProvider = Provider<int>((ref) {
  final list = ref.watch(notificationsProvider).value ?? const [];
  return list.where((n) => !n.read).length;
});
