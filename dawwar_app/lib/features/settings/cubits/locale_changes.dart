import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Emits when the app's language changes. Data the backend localizes via
/// Accept-Language (merchant names, challenge titles) must be refetched then.
extension LocaleChanges on SettingsCubit {
  Stream<Locale> get localeChanges =>
      stream.map((state) => state.locale).distinct();
}