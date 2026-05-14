/// Canonical API endpoint paths. Mirror of `gharse-web/src/lib/api/endpoints.ts`.
/// Never inline `/api/v1/...` strings in repositories — pull from here.
abstract final class ApiPaths {
  // Auth
  static const authOtpRequest = '/api/v1/auth/otp/request';
  static const authOtpVerify = '/api/v1/auth/otp/verify';
  static const authSignOut = '/api/v1/auth/sign-out';
  static const authMe = '/api/v1/auth/me';

  // Portal — maker side
  static const dashboard = '/api/v1/portal/dashboard';
  static const notifications = '/api/v1/notifications';

  // Orders
  static const orders = '/api/v1/orders';
  static String order(String id) => '/api/v1/orders/$id';

  // Menu
  static const menuItems = '/api/v1/menu/items';
  static String menuItem(String id) => '/api/v1/menu/items/$id';

  // Calendar
  static const calendar = '/api/v1/calendar';
  static const calendarCapacity = '/api/v1/calendar/capacity';

  // Earnings
  static const earnings = '/api/v1/earnings';

  // Reviews
  static const reviews = '/api/v1/reviews';
  static String reviewReply(String id) => '/api/v1/reviews/$id/reply';

  // Profile
  static const profile = '/api/v1/profile';

  // Public (landing data, featured makers)
  static const publicFeaturedMakers = '/api/v1/public/featured-makers';
}
