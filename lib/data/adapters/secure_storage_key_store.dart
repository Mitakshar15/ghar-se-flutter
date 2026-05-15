import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gharse_mobile/domain/ports/key_store.dart';

/// KeyStore adapter backed by `flutter_secure_storage`.
///
/// Android: AES-GCM in the Keystore. iOS: Keychain. Use-on-platforms
/// like web or desktop should swap to a different adapter — this is
/// the only file that knows.
class SecureStorageKeyStore implements KeyStore {
  SecureStorageKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// In-memory adapter — for tests + ephemeral flows.
class InMemoryKeyStore implements KeyStore {
  InMemoryKeyStore();
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }
}
