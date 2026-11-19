import 'package:dawwar_app/core/gen/assets.gen.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreenBody extends StatelessWidget {
  const SplashScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Animate(
      onComplete: (controller) {
        Future.delayed(const .new(seconds: 1));
        OnboardingRoute().go(context);
      },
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