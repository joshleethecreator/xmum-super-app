import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:xmum_app/router/routes.dart';

/// Redirects unauthenticated users to [Routes.login].
///
/// Attach as the [GoRouter.redirect] callback after reading session state
/// from the Riverpod container passed to the router provider.
String? authGuard(Ref ref, GoRouterState state) {
  final session = ref.read(sessionStateProvider);
  final isAuthenticated = session.valueOrNull?.isAuthenticated ?? false;
  final isGoingToAuth = state.matchedLocation == Routes.login ||
      state.matchedLocation == Routes.register;

  if (!isAuthenticated && !isGoingToAuth) {
    return Routes.login;
  }
  if (isAuthenticated && isGoingToAuth) {
    return Routes.confessionFeed;
  }
  return null;
}
