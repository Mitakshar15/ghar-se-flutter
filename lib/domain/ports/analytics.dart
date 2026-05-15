/// Analytics — type-safe event sink.
///
/// We model events as named records so adapters (Firebase Analytics,
/// Mixpanel, Amplitude, server-side analytics, etc.) can map them to
/// their own SDK calls without screens knowing the difference.
///
/// Add a new event = add a method here + a default no-op + impl in
/// adapters. The default impl is a no-op so screens never crash on a
/// missing analytics provider.
abstract class Analytics {
  const Analytics();

  // ── Buyer funnel ──────────────────────────────────────────────────
  Future<void> viewedHome() async {}
  Future<void> openedMaker(String makerId) async {}
  Future<void> addedToCart(String itemId, {required int quantity}) async {}
  Future<void> placedOrder(String orderId, {required int totalInr}) async {}
  Future<void> searched(String query) async {}

  // ── Maker funnel ──────────────────────────────────────────────────
  Future<void> makerAcceptedOrder(String orderId) async {}
  Future<void> makerToggledItem(String itemId, {required bool paused}) async {}

  // ── Plumbing ──────────────────────────────────────────────────────
  Future<void> identify(String userId) async {}
  Future<void> reset() async {}
}

/// Default no-op — drop into any provider that hasn't been overridden.
class NoopAnalytics extends Analytics {
  const NoopAnalytics();
}
