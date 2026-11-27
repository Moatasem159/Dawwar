import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/presentation/screens/auh_shell_route.dart';
import 'package:dawwar_app/features/auth/presentation/screens/login_screen.dart';
import 'package:dawwar_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:dawwar_app/features/home/presentation/screens/home_shell.dart';
import 'package:dawwar_app/features/settings/presentation/screens/on_boarding_screen.dart';
import 'package:dawwar_app/features/settings/presentation/screens/welcome_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dawwar_app/features/splash/presentation/screens/splash_screen.dart';

part 'app_router.g.dart';
part 'routes/home_shell.dart';
part 'routes/auth_routes.dart';
part 'routes/settings_routes.dart';

part 'route_animations/horizontal_slide.dart';

part 'route_animations/scale_from_center.dart';

part 'route_animations/slide_from_down_to_up.dart';

part 'route_animations/slide_from_up_to_down.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>(
  debugLabel: "appRouter",
);

class AppRouter {
  final AuthSession _session;

  new(this._session);
  late final GoRouter router = GoRouter(
    initialLocation: "/",
    debugLogDiagnostics: true,
    routes: $appRoutes,
    navigatorKey: navigatorKey,
    refreshListenable: _session,
    redirect: _guard,
  );
  static const Set<String> _guestOnlyPaths = {
    '/onboarding',
    '/welcome',
    '/login/old-login',
    '/login/new-login',
    '/otp',
  };
  String? _guard(BuildContext context, GoRouterState state) {
    final String path = state.matchedLocation;
    // Splash routes itself once the session is restored.
    if (path == const InitialRoute().location) return null;

    final bool isGuestOnly = _guestOnlyPaths.contains(path);
    if (!_session.isAuthenticated && !isGuestOnly) {
      return const OnboardingRoute().location;
    }
    if (_session.isAuthenticated && isGuestOnly) {
      return const HomeRouteData().location;
    }
    return null;
  }
}


@TypedGoRoute<InitialRoute>(path: '/')
class InitialRoute extends GoRouteData with $InitialRoute {
  const InitialRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}