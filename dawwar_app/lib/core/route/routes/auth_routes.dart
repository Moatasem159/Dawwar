part of '../app_router.dart';

enum LoginStatus { oldLogin, newLogin }

@TypedGoRoute<LoginRoute>(path: '/login:loginStatus')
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

@TypedGoRoute<OtpRoute>(path: '/otp')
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