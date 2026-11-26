part of '../app_theme.dart';

class _ProgressIndicatorTheme {
  const _ProgressIndicatorTheme();
  static const double strokeWidth = 1.5;
  static const double radius = 20;
  static const Color circularTrackColor = DarkColors.primary;
  static const BoxConstraints constraints = BoxConstraints.tightFor(
    width: radius,
    height: radius,
  );

  static ProgressIndicatorThemeData get light =>
      const ProgressIndicatorThemeData(
        strokeWidth: strokeWidth,
        constraints: constraints,
        circularTrackColor: circularTrackColor,
        color: LightColors.light,
      );
  static ProgressIndicatorThemeData get dark =>
      const ProgressIndicatorThemeData(
        strokeWidth: strokeWidth,
        constraints: constraints,
        circularTrackColor: circularTrackColor,
        color: DarkColors.outline,
      );
}