

import 'package:material_ui/material_ui.dart';

extension ThemesExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  bool get isDark => theme.brightness == .dark;

  ColorScheme get colorScheme => theme.colorScheme;
  Color get scaffoldBackgroundColor => theme.scaffoldBackgroundColor;
}
//
// extension TextThemeExtension on BuildContext {
//   TextTheme get textTheme => Theme.of(this).textTheme;
//
//   TextStyleVariants get s48 => TextStyleVariants(textTheme.displayLarge!);
//
//   TextStyleVariants get s40 => TextStyleVariants(textTheme.displayMedium!);
//
//   TextStyleVariants get s32 => TextStyleVariants(textTheme.displaySmall!);
//
//   TextStyleVariants get s28 => TextStyleVariants(textTheme.headlineLarge!);
//
//   TextStyleVariants get s24 => TextStyleVariants(textTheme.headlineMedium!);
//
//   TextStyleVariants get s20 => TextStyleVariants(textTheme.headlineSmall!);
//
//   TextStyleVariants get s18 => TextStyleVariants(textTheme.titleLarge!);
//
//   TextStyleVariants get s16 => TextStyleVariants(textTheme.titleMedium!);
//
//   TextStyleVariants get s14 => TextStyleVariants(textTheme.titleSmall!);
//
//   TextStyleVariants get s12 => TextStyleVariants(textTheme.labelLarge!);
//
//   TextStyleVariants get s10 => TextStyleVariants(textTheme.labelMedium!);
//
//   TextStyleVariants get s8 => TextStyleVariants(textTheme.labelSmall!);
// }
//
// final class TextStyleVariants {
//   final TextStyle _base;
//
//   const TextStyleVariants(this._base);
//
//   TextStyle get bold => _base.copyWith(fontWeight: .w700);
//
//   TextStyle get semiBold => _base.copyWith(fontWeight: .w600);
//
//   TextStyle get medium => _base.copyWith(fontWeight: .w500);
//
//   TextStyle get regular => _base.copyWith(fontWeight: .w400);
//
//   TextStyle get light => _base.copyWith(fontWeight: .w300);
// }