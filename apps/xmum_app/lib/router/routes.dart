/// Authoritative route path constants for the entire app.
///
/// Features expose typed route definitions; these constants are the
/// single source of truth for path strings used across deep links,
/// push notifications, and in-app navigation.
abstract final class Routes {
  // Auth
  static const String login = '/login';
  static const String register = '/register';

  // Confession
  static const String confessionFeed = '/confession';
  static const String confessionDetail = '/confession/:id';

  // Campus Driver
  static const String campusDriverHome = '/campus-driver';
  static const String campusDriverRequest = '/campus-driver/request';
  static const String campusDriverTrip = '/campus-driver/trip/:id';

  // Notifications
  static const String notifications = '/notifications';
}
