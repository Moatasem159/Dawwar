part of 'settings_cubit.dart';

final class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final Locale locale;
  final bool onBoardingCompleted;

  const SettingsState({
    required this.themeMode,
    required this.locale,
    this.onBoardingCompleted = false,
  });

  factory SettingsState.fromJson(Map<String, dynamic> json) {
    return SettingsState(
      themeMode: json['themeMode'] == 'light' ? .light : .dark,
      locale: json['locale'] == "en" ? const Locale("en") : const Locale("ar"),
      onBoardingCompleted: json['onBoardingCompleted'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    'themeMode': themeMode == .light ? 'light' : 'dark',
    'locale': locale.languageCode,
    'onBoardingCompleted': onBoardingCompleted,
  };

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    bool? onBoardingCompleted,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      onBoardingCompleted: onBoardingCompleted ?? this.onBoardingCompleted,
    );
  }

  @override
  List<Object> get props => [themeMode, locale, onBoardingCompleted];
}