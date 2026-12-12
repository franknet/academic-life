import 'package:academic_life/features/home/data/repository_impl.dart';
import 'package:academic_life/features/home/domain/repository.dart';
import 'package:academic_life/features/home/domain/usecases/get_initial_home_tab_use_case.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:get_it/get_it.dart';

class HomeDI {
  static void register(GetIt getIt) {
    // Repositories
    getIt.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl());

    // Use Cases
    getIt.registerLazySingleton<GetInitialHomeTabUseCase>(
      () => GetInitialHomeTabUseCase(repository: getIt<HomeRepository>()),
    );

    // BLoCs
    getIt.registerFactory<HomeBloc>(
      () => HomeBloc(
        getInitialHomeTabUseCase: getIt<GetInitialHomeTabUseCase>(),
      ),
    );
  }
}
