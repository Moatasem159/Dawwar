import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class Dawwar extends StatelessWidget {
  final AppTheme theme;
  final AppRouter router;
  final AppLocalizationsSetup appLocalizationsSetup;

  const Dawwar({
    super.key,
    required this.theme,
    required this.router,
    required this.appLocalizationsSetup,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: GetIt.I<SettingsCubit>(),
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            themeMode: state.themeMode,
            locale: state.locale,
            theme: theme.lightTheme,
            darkTheme: theme.darkTheme,
            routerConfig: router.router,
            scrollBehavior: const ScrollBehavior().copyWith(overscroll: false),
            supportedLocales: appLocalizationsSetup.supportedLocales,
            localizationsDelegates: appLocalizationsSetup.delegates,
            localeResolutionCallback: appLocalizationsSetup
                .localeResolutionCallback,
          );
        },
      ),
    );
  }
}