import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/address.dart';

class AddressNotFound implements Exception {
  const AddressNotFound(this.id);
  final String id;
  @override
  String toString() => 'AddressNotFound: $id';
}

abstract interface class AddressRepository {
  Future<List<Address>> fetchAll();
  Future<Address> upsert(Address address);
  Future<void> delete(String id);
}

/// Mock — in-memory mutable list seeded from fixtures. Singleton via
/// the Riverpod provider so checkout + addresses screen read/write the
/// same list within a session.
class MockAddressRepository implements AddressRepository {
  MockAddressRepository();

  final List<Address> _addresses = List<Address>.from(mockAddresses);
  int _nextId = 100;

  @override
  Future<List<Address>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return List.unmodifiable(_addresses);
  }

  @override
  Future<Address> upsert(Address address) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final id = address.id.isEmpty ? 'addr-${_nextId++}' : address.id;
    final stored = Address(
      id: id,
      label: address.label,
      line1: address.line1,
      line2: address.line2,
      city: address.city,
      pin: address.pin,
      landmark: address.landmark,
      lat: address.lat,
      lng: address.lng,
      iconName: address.iconName,
    );
    final idx = _addresses.indexWhere((a) => a.id == id);
    if (idx == -1) {
      _addresses.add(stored);
    } else {
      _addresses[idx] = stored;
    }
    return stored;
  }

  @override
  Future<void> delete(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _addresses.removeWhere((a) => a.id == id);
  }
}

class ApiAddressRepository implements AddressRepository {
  const ApiAddressRepository();

  @override
  Future<List<Address>> fetchAll() =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<Address> upsert(Address address) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<void> delete(String id) =>
      throw UnimplementedError('Real API not wired yet.');
}

final addressRepositoryProvider = Provider<AddressRepository>((ref) {
  return Env.useMocks
      ? MockAddressRepository()
      : const ApiAddressRepository();
});

final addressesProvider = FutureProvider<List<Address>>((ref) async {
  return ref.watch(addressRepositoryProvider).fetchAll();
});

/// SelectedAddressController — holds the id of the address the buyer is
/// currently delivering to. Used by the Home pill and checkout default.
///
/// `null` = "follow last-saved", which is what new users see. The
/// moment the user picks something explicitly from the location dropdown
/// on Home, we pin it here so adding a different address later doesn't
/// silently switch the delivery target out from under them.
class SelectedAddressController extends Notifier<String?> {
  @override
  String? build() => null;

  // Riverpod Notifier API is conventionally method-shaped (notifier.select,
  // notifier.clear) so call sites read naturally — `read(...).select(id)`
  // beats `read(...).selected = id`. Suppress the setter-shape lint.
  // ignore: use_setters_to_change_properties
  void select(String id) => state = id;
  void clear() => state = null;
}

final selectedAddressIdProvider =
    NotifierProvider<SelectedAddressController, String?>(
  SelectedAddressController.new,
);

/// currentAddressProvider — derived: explicit selection if set + still
/// exists, otherwise the most recently saved entry, otherwise null.
final currentAddressProvider = Provider<Address?>((ref) {
  final list = ref.watch(addressesProvider).value;
  if (list == null || list.isEmpty) return null;
  final selectedId = ref.watch(selectedAddressIdProvider);
  if (selectedId != null) {
    for (final a in list) {
      if (a.id == selectedId) return a;
    }
  }
  return list.last;
});
