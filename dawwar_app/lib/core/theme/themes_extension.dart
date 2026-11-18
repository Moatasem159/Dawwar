import 'package:dawwar_app/core/theme/themes/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

extension ThemesExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  bool get isDark => theme.brightness == .dark;

  ColorScheme get colorScheme => theme.colorScheme;

  Color get primary => colorScheme.primary;

  BorderColors get borderColors => theme.extension<BorderColors>()!;
  TextColors get textColors => theme.extension<TextColors>()!;
}

extension TextThemeExtension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;

  TextStyle get s52 => textTheme.displayLarge!;

  TextStyle get s40 => textTheme.displayMedium!;

  TextStyle get s32 => textTheme.displaySmall!;

  TextStyle get s28 => textTheme.headlineLarge!;

  TextStyle get s24 => textTheme.headlineMedium!;

  TextStyle get s20 => textTheme.headlineSmall!;

  TextStyle get s18 => textTheme.titleLarge!;

  TextStyle get s16 => textTheme.titleMedium!;

  TextStyle get s14 => textTheme.titleSmall!;

  TextStyle get s12 => textTheme.labelLarge!;

  TextStyle get s10 => textTheme.labelMedium!;

  TextStyle get s8 => textTheme.labelSmall!;
}

extension TextStyleX on TextStyle {
  TextStyle get bold => copyWith(fontWeight: .w700);

  TextStyle get semiBold => copyWith(fontWeight: .w600);

  TextStyle get medium => copyWith(fontWeight: .w500);

  TextStyle get regular => copyWith(fontWeight: .w400);

  TextStyle get light => copyWith(fontWeight: .w300);

  TextStyle withColor(Color color) => apply(color: color);
}