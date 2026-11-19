part of '../app_router.dart';

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return HorizontalSlide(
      key: state.pageKey,
      direction: .leftToRight,
      name: state.name,
      restorationId: state.uri.path,
      child: const OnBoardingScreen(),
    );
  }
}

@TypedGoRoute<WelcomeRoute>(path: '/welcome')
class WelcomeRoute extends GoRouteData with $WelcomeRoute {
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