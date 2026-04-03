import 'package:feature_auth/feature_auth.dart';
import 'package:feature_campus_driver/feature_campus_driver.dart';
import 'package:feature_confession/feature_confession.dart';
import 'package:feature_notifications/feature_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:xmum_app/router/guards/auth_guard.dart';

part 'app_router.g.dart';

/// The single authoritative [GoRouter] for the app.
///
/// Route definitions are sourced from each feature package; the shell
/// owns the root configuration, redirects, and deep-link entry points.
@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) => authGuard(ref, state),
    routes: [
      // Each feature exposes a List<RouteBase> consumed here.
      ...authRoutes,
      ...confessionRoutes,
      ...campusDriverRoutes,
      ...notificationRoutes,
    ],
  );
}
