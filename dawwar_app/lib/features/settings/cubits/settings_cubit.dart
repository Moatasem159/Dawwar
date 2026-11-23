import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

part 'settings_state.dart';

@lazySingleton
class SettingsCubit extends HydratedCubit<SettingsState> {
  SettingsCubit()
      : super(const SettingsState(locale: Locale('ar'), themeMode: .dark));

  void toggleThemeMode() {
    emit(state.copyWith(themeMode: state.themeMode == .dark ? .light : .dark));
  }

  void setLocale(Locale locale) {
    emit(state.copyWith(locale: locale));
  }

  void completeIntro() {
    emit(state.copyWith(onBoardingCompleted: true));
  }


  @override
  SettingsState? fromJson(Map<String, dynamic> json) {
    return SettingsState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(SettingsState state) {
    return state.toJson();
  }
}