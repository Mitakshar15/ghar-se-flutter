import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/order.dart';
import 'package:gharse_mobile/domain/payment_method.dart';

class OrderNotFound implements Exception {
  const OrderNotFound(this.id);
  final String id;
  @override
  String toString() => 'OrderNotFound: $id';
}

class EmptyCart implements Exception {
  const EmptyCart();
  @override
  String toString() => 'EmptyCart';
}

class MultiMakerCartNotSupported implements Exception {
  const MultiMakerCartNotSupported();
  @override
  String toString() => 'MultiMakerCartNotSupported';
}

abstract interface class OrderRepository {
  /// Place an order. Real backend will return the persisted Order with a
  /// server-assigned id + ETA; the mock simulates that locally.
  Future<Order> placeOrder({
    required List<CartLine> lines,
    required Address address,
    required PaymentMethod payment,
  });

  Future<List<Order>> fetchOrders();

  Future<Order> fetchOrder(String id);
}

class MockOrderRepository implements OrderRepository {
  MockOrderRepository();

  // Mutable copy so placeOrder can prepend new orders.
  final List<Order> _orders = List<Order>.from(mockOrders);
  int _nextId = 1100;

  @override
  Future<Order> placeOrder({
    required List<CartLine> lines,
    required Address address,
    required PaymentMethod payment,
  }) async {
    if (lines.isEmpty) throw const EmptyCart();
    final makerId = lines.first.makerId;
    if (lines.any((l) => l.makerId != makerId)) {
      // Multi-maker carts will eventually split server-side. For Phase 4
      // we surface the limitation explicitly rather than silently dropping
      // lines.
      throw const MultiMakerCartNotSupported();
    }
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final subtotal = lines.fold<int>(0, (s, l) => s + l.lineTotal);
    const fee = 10;
    final maxLead =
        lines.map((l) => l.leadTimeDays).fold<int>(0, (a, b) => a > b ? a : b);
    final now = DateTime.now();
    final order = Order(
      id: 'GS${_nextId++}',
      status: OrderStatus.placed,
      escrow: EscrowState.held,
      makerId: makerId,
      makerName: lines.first.makerName,
      lines: List<CartLine>.unmodifiable(lines),
      address: address,
      subtotalInr: subtotal,
      platformFeeInr: fee,
      totalInr: subtotal + fee,
      placedAt: now,
      etaDate: now.add(Duration(days: maxLead)),
    );
    _orders.insert(0, order);
    return order;
  }

  @override
  Future<List<Order>> fetchOrders() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    // Active first (sorted by ETA ascending), then past (most recent first).
    final active = _orders.where((o) => o.status.isActive).toList()
      ..sort((a, b) => a.etaDate.compareTo(b.etaDate));
    final past = _orders.where((o) => !o.status.isActive).toList()
      ..sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return [...active, ...past];
  }

  @override
  Future<Order> fetchOrder(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final o in _orders) {
      if (o.id == id) return o;
    }
    throw OrderNotFound(id);
  }
}

class ApiOrderRepository implements OrderRepository {
  const ApiOrderRepository();

  @override
  Future<Order> placeOrder({
    required List<CartLine> lines,
    required Address address,
    required PaymentMethod payment,
  }) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<List<Order>> fetchOrders() =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<Order> fetchOrder(String id) =>
      throw UnimplementedError('Real API not wired yet.');
}

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return Env.useMocks ? MockOrderRepository() : const ApiOrderRepository();
});

final ordersListProvider = FutureProvider<List<Order>>((ref) async {
  return ref.watch(orderRepositoryProvider).fetchOrders();
});

// Inferred type is an internal Riverpod class — see maker_repository.dart
// for the same situation. Suppress.
// ignore: specify_nonobvious_property_types
final orderProvider =
    FutureProvider.autoDispose.family<Order, String>((ref, id) async {
  return ref.watch(orderRepositoryProvider).fetchOrder(id);
});
