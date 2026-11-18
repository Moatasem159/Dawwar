import 'package:material_ui/material_ui.dart';

class BorderColors extends ThemeExtension<BorderColors> {
  BorderColors({required this.normal, required this.strong});

  final Color normal;
  final Color strong;

  @override
  ThemeExtension<BorderColors> copyWith({Color? normal, Color? strong}) {
    return BorderColors(
      normal: normal ?? this.normal,
      strong: strong ?? this.strong,
    );
  }

  @override
  ThemeExtension<BorderColors> lerp(
    covariant ThemeExtension<BorderColors>? other,
    double t,
  ) {
    if (other is! BorderColors) {
      return this;
    }

    return BorderColors(
      normal: Color.lerp(normal, other.normal, t)!,
      strong: Color.lerp(strong, other.strong, t)!,
    );
  }
}

class TextColors extends ThemeExtension<TextColors> {
  TextColors({required this.primary, required this.secondary});

  final Color primary;
  final Color secondary;

  @override
  ThemeExtension<TextColors> copyWith({Color? primary, Color? secondary}) {
    return TextColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
    );
  }

  @override
  ThemeExtension<TextColors> lerp(
    covariant ThemeExtension<TextColors>? other,
    double t,
  ) {
    if (other is! TextColors) {
      return this;
    }

    return TextColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
    );
  }
}