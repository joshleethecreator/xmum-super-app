import 'package:feature_auth/src/presentation/login_screen.dart';
import 'package:feature_auth/src/presentation/register_screen.dart';
import 'package:go_router/go_router.dart';

/// Auth routes consumed by the shell router.
///
/// Paths must stay aligned with [Routes] in `apps/xmum_app/lib/router/routes.dart`.
final List<RouteBase> authRoutes = [
  GoRoute(
    path: '/login',
    name: 'login',
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    path: '/register',
    name: 'register',
    builder: (context, state) => const RegisterScreen(),
  ),
];
