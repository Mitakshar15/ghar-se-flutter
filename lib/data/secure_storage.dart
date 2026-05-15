// Legacy shim — kept so existing imports compile. Prefer importing the
// port + provider directly:
//
//   import 'package:gharse_mobile/data/providers/infrastructure.dart'
//     show keyStoreProvider;
//   import 'package:gharse_mobile/domain/ports/key_store.dart';
//
// `secureStorageProvider` here is just an alias for `keyStoreProvider`
// so call sites in api_client and auth_controller keep resolving.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/data/providers/infrastructure.dart';
import 'package:gharse_mobile/domain/ports/key_store.dart';

export 'package:gharse_mobile/data/providers/infrastructure.dart'
    show keyStoreProvider;
export 'package:gharse_mobile/domain/ports/key_store.dart'
    show KeyStore, SecureKeys;

/// Alias matching the previous provider name so existing imports
/// (`secureStorageProvider`) keep resolving to the right thing.
final Provider<KeyStore> secureStorageProvider = keyStoreProvider;
