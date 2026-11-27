part of '../app_router.dart';

@TypedStatefulShellRoute<HomeShell>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<HomeData>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<HomeRouteData>(path: "/home", name: "home"),
      ],
    ),
  ],
)
class HomeShell extends StatefulShellRouteData {
  const HomeShell();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => HomeShellScreen(navigationShell: navigationShell);
}

final GlobalKey<NavigatorState> _homeDataKey = GlobalKey<NavigatorState>(
  debugLabel: 'homeRoute',
);

class HomeData extends StatefulShellBranchData {
  static final GlobalKey<NavigatorState> $navigatorKey = _homeDataKey;

  const HomeData();
}

class HomeRouteData extends GoRouteData with $HomeRouteData {
  const HomeRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SizedBox();
  }
}