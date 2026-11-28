part of '../app_router.dart';

enum LoginStatus { oldLogin, newLogin }

class WelcomeRoute extends GoRouteData with $WelcomeRoute {
  const WelcomeRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: const WelcomeScreen(),
    );
  }
}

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
  final OtpScreenParams? $extra;

  const OtpRoute(this.$extra);

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: OtpScreen(params: $extra ?? const OtpScreenParams.empty()),
    );
  }
}

@TypedShellRoute<SignupShellRoute>(
  routes: <TypedRoute<RouteData>>[
    TypedGoRoute<WelcomeRoute>(
      path: '/welcome',
      routes: [
        TypedGoRoute<LoginRoute>(path: 'login'),
        TypedGoRoute<CreateUserRoute>(path: 'createUser'),
        TypedGoRoute<OtpRoute>(path: 'otp'),
      ],
    ),
  ],
)
class SignupShellRoute extends ShellRouteData {
  const SignupShellRoute();

  @override
  Page<void> pageBuilder(
    BuildContext context,
    GoRouterState state,
    Widget navigator,
  ) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: AuthShellRoute(child: navigator),
    );
  }
}

class CreateUserRoute extends GoRouteData with $CreateUserRoute {
  final RequestOtpRequest $extra;

  const CreateUserRoute(this.$extra);

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .rightToLeft,
      name: state.name,
      restorationId: state.uri.path,
      child: CreateUserScreen(params: $extra),
    );
  }
}