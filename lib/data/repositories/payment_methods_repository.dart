import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/payment_method.dart';

// Single method today, will grow (addCard, removeCard, set-default). Keep
// the interface so the mock/api swap stays clean.
// ignore: one_member_abstracts
abstract interface class PaymentMethodsRepository {
  Future<List<PaymentMethod>> fetchAll();
}

class MockPaymentMethodsRepository implements PaymentMethodsRepository {
  const MockPaymentMethodsRepository();

  @override
  Future<List<PaymentMethod>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return mockPaymentMethods;
  }
}

class ApiPaymentMethodsRepository implements PaymentMethodsRepository {
  const ApiPaymentMethodsRepository();

  @override
  Future<List<PaymentMethod>> fetchAll() =>
      throw UnimplementedError('Real API not wired yet.');
}

final paymentMethodsRepositoryProvider =
    Provider<PaymentMethodsRepository>((ref) {
  return Env.useMocks
      ? const MockPaymentMethodsRepository()
      : const ApiPaymentMethodsRepository();
});

final paymentMethodsProvider =
    FutureProvider<List<PaymentMethod>>((ref) async {
  return ref.watch(paymentMethodsRepositoryProvider).fetchAll();
});
