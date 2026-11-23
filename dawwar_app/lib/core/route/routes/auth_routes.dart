part of '../app_router.dart';

enum LoginStatus { oldLogin, newLogin }

@TypedGoRoute<LoginRoute>(path: '/login:loginStatus')
class LoginRoute extends GoRouteData with $LoginRoute {
  final LoginStatus loginStatus;

  const LoginRoute(this.loginStatus);

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      LoginScreen(loginStatus: loginStatus);
}