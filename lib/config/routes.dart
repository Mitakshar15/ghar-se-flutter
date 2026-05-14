/// Canonical route paths. Always reference these constants — never inline
/// `/sign-in` style strings in widgets. Mirrors `gharse-web/src/config/routes.ts`
/// path keys so deep-link parity is easy when the time comes.
abstract final class GsRoutes {
  static const splash = '/';
  static const onboard = '/onboard';
  static const login = '/sign-in';
  static const otp = '/sign-in/otp';
  static const location = '/location';

  // Buyer shell — bottom-nav root with tabs.
  static const home = '/home';
  static const browse = '/browse';
  static const cart = '/cart';
  static const orders = '/orders';
  static const account = '/account';

  // Buyer deep destinations.
  static const category = '/category/:id';
  static const maker = '/maker/:id';
  static const item = '/item/:id';
  static const hampers = '/hampers';
  static const hamper = '/hamper/:id';
  static const festival = '/festival/:id';
  static const offers = '/offers';
  static const checkout = '/checkout';
  static const tracking = '/orders/:id/tracking';
  static const orderSuccess = '/orders/:id/success';
  static const rateOrder = '/orders/:id/rate';
  static const addresses = '/addresses';
  static const addAddress = '/addresses/new';
  static const wallet = '/wallet';
  static const plus = '/plus';
  static const help = '/help';
  static const notifications = '/notifications';
  static const refer = '/refer';
  static const ourStory = '/story';

  // Maker mode.
  static const makerOnboard = '/maker/onboard';
  static const makerDashboard = '/maker/dashboard';
  static const makerOrders = '/maker/orders';
  static const makerMenu = '/maker/menu';
  static const makerCalendar = '/maker/calendar';
  static const makerEarnings = '/maker/earnings';
}
