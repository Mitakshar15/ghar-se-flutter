import 'package:connectivity_plus/connectivity_plus.dart' as cp;
import 'package:gharse_mobile/domain/ports/connectivity.dart';

/// Adapter that reduces `connectivity_plus`'s detailed result list (each
/// item is wifi/mobile/ethernet/vpn/bluetooth/none/other) to our 3-state
/// enum. The app cares "online vs offline", not the radio type.
class ConnectivityPlusAdapter implements Connectivity {
  ConnectivityPlusAdapter([cp.Connectivity? probe])
      : _probe = probe ?? cp.Connectivity();

  final cp.Connectivity _probe;

  static ConnectivityStatus _reduce(List<cp.ConnectivityResult> results) {
    if (results.isEmpty) return ConnectivityStatus.unknown;
    if (results.every((r) => r == cp.ConnectivityResult.none)) {
      return ConnectivityStatus.offline;
    }
    return ConnectivityStatus.online;
  }

  @override
  Future<ConnectivityStatus> current() async {
    final results = await _probe.checkConnectivity();
    return _reduce(results);
  }

  @override
  Stream<ConnectivityStatus> changes() =>
      _probe.onConnectivityChanged.map(_reduce);
}
