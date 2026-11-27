part of '../app_router.dart';

enum LoginStatus { oldLogin, newLogin }

class LoginRoute extends GoRouteData with $LoginRoute {
  final LoginStatus loginStatus;

  const LoginRoute(this.loginStatus);

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: LoginScreen(loginStatus: loginStatus),
    );
  }
}

class OtpRoute extends GoRouteData with $OtpRoute {
  final OtpScreenParams $extra;

  const OtpRoute(this.$extra);

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: OtpScreen(params: $extra),
    );
  }
}

@TypedShellRoute<SignupShellRoute>(
  routes: <TypedRoute<RouteData>>[
    TypedGoRoute<LoginRoute>(path: '/login/:loginStatus'),
    TypedGoRoute<OtpRoute>(path: '/otp'),
  ],
)
class SignupShellRoute extends ShellRouteData {
  const SignupShellRoute();

  @override
  Page<void> pageBuilder(BuildContext context,
      GoRouterState state,
      Widget navigator,) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: AuthShellRoute(child: navigator),
    );
  }
}