import 'package:dawwar_app/bloc_observer.dart';
import 'package:get_it/get_it.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:path_provider/path_provider.dart';
import 'dependency_injection.config.dart';
@InjectableInit(initializerName: 'init', preferRelativeImports: true)
Future<void> configureDependencies() async => GetIt.I.init();

Future<void> setupConfiguration() async {
  await Future.wait([configureDependencies(), _setupBloc()]);
}

Future<void> _setupBloc() async {
  Bloc.observer = AppBlocObserver();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getApplicationDocumentsDirectory()).path,
    ),
  );
}