import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:get_it/get_it.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/data/repository_impl.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';

class DisciplinesDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<DisciplinesApi>(
      () => DisciplinesApi(client: getIt<HttpClient>()),
    );

    // Repositories
    getIt.registerLazySingleton<DisciplinesRepository>(
      () => DisciplineRepositoryImpl(disciplinesApi: getIt<DisciplinesApi>()),
    );

    // Use Cases
    getIt.registerLazySingleton<GetDisciplinesUseCase>(
      () => GetDisciplinesUseCase(repository: getIt<DisciplinesRepository>()),
    );

    // BLoCs
    getIt.registerFactory<DisciplinesBloc>(
      () => DisciplinesBloc(useCase: getIt<GetDisciplinesUseCase>()),
    );
    getIt.registerFactoryParam<DisciplineBloc, DisciplineEntity?, void>(
      (initialDiscipline, _) => DisciplineBloc(
        getDisciplinesUseCase: getIt<GetDisciplinesUseCase>(),
        initialDiscipline: initialDiscipline,
      ),
    );
  }
}
