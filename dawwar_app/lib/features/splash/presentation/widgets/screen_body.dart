import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/core/gen/assets.gen.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get_it/get_it.dart';

class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody> {
  @override
  void initState() {
    super.initState();
  }
  Future<void> _routeToStart() async {
    final AuthSession session = GetIt.I<AuthSession>();
    final bool onBoardingCompleted =
        GetIt.I<SettingsCubit>().state.onBoardingCompleted;
    await Future.wait([
      // The iOS Keychain survives reInstalls, so drop stale tokens.
      onBoardingCompleted ? session.restore() : session.clear(),
      Future<void>.delayed(const Duration(seconds: 1)),
    ]);
    if (!mounted) return;
    if (!onBoardingCompleted) {
      const OnboardingRoute().go(context);
    } else if (session.isAuthenticated) {
      const HomeRouteData().go(context);
    } else {
      const WelcomeRoute().go(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Animate(
      onComplete: (controller) => _routeToStart(),
      effects: [
        const FadeEffect(
          duration: .new(seconds: 2),
          curve: Curves.fastEaseInToSlowEaseOut,
        ),
      ],
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.s46),
        child: Center(
          child: context.isDark
              ? Assets.images.logo.darkLogo.image()
              : Assets.images.logo.lightLogo.image(),
        ),
      ),
    );
  }
}