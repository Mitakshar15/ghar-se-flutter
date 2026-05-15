/// KeyStore — secure key/value storage for tokens + small secrets.
///
/// Adapters live in `data/adapters/`. The default impl wraps
/// `flutter_secure_storage`; tests use an in-memory impl; biometric-
/// gated variants can plug in later without touching call sites.
abstract interface class KeyStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

/// Canonical key names. Inline strings drift; constants don't.
abstract final class SecureKeys {
  static const accessToken = 'access_token';
  static const refreshToken = 'refresh_token';
}
