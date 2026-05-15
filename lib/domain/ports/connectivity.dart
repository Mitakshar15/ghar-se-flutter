/// ConnectivityStatus — coarse view of "are we online".
///
/// Adapters reduce platform connectivity APIs (`connectivity_plus`,
/// `internet_connection_checker`, etc.) to this 3-state enum so UI
/// banners don't need to know about Wi-Fi vs cellular vs VPN.
enum ConnectivityStatus { online, offline, unknown }

/// Connectivity — stream of online/offline transitions.
abstract interface class Connectivity {
  Stream<ConnectivityStatus> changes();
  Future<ConnectivityStatus> current();
}
