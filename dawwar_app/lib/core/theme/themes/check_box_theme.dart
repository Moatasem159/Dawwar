part of '../app_theme.dart';

class _CheckBoxTheme {
  const _CheckBoxTheme();

  static const BorderRadius radius = .all(.circular(6));
  static const BorderSide lightBorder = BorderSide(
    color: LightColors.defaultBorder,
  );
  static const BorderSide darkBorder = BorderSide(
    color: DarkColors.defaultBorder,
  );
  static const OutlinedBorder lightShape = RoundedSuperellipseBorder(
    borderRadius: radius,
    side: lightBorder,
  );
  static const OutlinedBorder darkShape = RoundedSuperellipseBorder(
    borderRadius: radius,
    side: darkBorder,
  );

  static CheckboxThemeData get light => const CheckboxThemeData(
    shape: lightShape,
    splashRadius: 12,
    visualDensity: .comfortable,
    materialTapTargetSize: .shrinkWrap,
    checkColor: WidgetStatePropertyAll(LightColors.primary),
    fillColor: WidgetStatePropertyAll(LightColors.cardBackground),
  );

  static CheckboxThemeData get dark => const CheckboxThemeData(
    shape: darkShape,
    splashRadius: 12,
    visualDensity: .comfortable,
    materialTapTargetSize: .shrinkWrap,
    checkColor: WidgetStatePropertyAll(DarkColors.primary),
    fillColor: WidgetStatePropertyAll(DarkColors.cardBackground),
  );
}