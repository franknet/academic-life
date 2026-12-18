import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_database.dart';
import 'package:academic_life/features/disciplines/data/repository_impl.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/add_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/delete_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/update_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/watch_disciplines_summary_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:get_it/get_it.dart';

class DisciplinesDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<DisciplinesApi>(
      () => DisciplinesApi(client: getIt<HttpClient>()),
    );
    getIt.registerLazySingleton<DisciplinesDatabase>(
      () =>
          DisciplinesDatabase(authDataSource: getIt<AuthFirebaseDataSource>()),
    );

    // Repositories
    getIt.registerLazySingleton<DisciplinesRepository>(
      () => DisciplineRepositoryImpl(
        disciplinesApi: getIt<DisciplinesApi>(),
        disciplinesDatabase: getIt<DisciplinesDatabase>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<GetDisciplinesUseCase>(
      () => GetDisciplinesUseCase(repository: getIt<DisciplinesRepository>()),
    );
    getIt.registerLazySingleton<WatchDisciplinesSummaryUseCase>(
      () => WatchDisciplinesSummaryUseCase(
        repository: getIt<DisciplinesRepository>(),
      ),
    );
    getIt.registerLazySingleton<AddDisciplineUseCase>(
      () => AddDisciplineUseCase(repository: getIt<DisciplinesRepository>()),
    );
    getIt.registerLazySingleton<UpdateDisciplineUseCase>(
      () => UpdateDisciplineUseCase(repository: getIt<DisciplinesRepository>()),
    );
    getIt.registerLazySingleton<DeleteDisciplineUseCase>(
      () => DeleteDisciplineUseCase(repository: getIt<DisciplinesRepository>()),
    );

    // BLoCs
    getIt.registerFactory<DisciplinesBloc>(
      () => DisciplinesBloc(
        getDisciplinesUseCase: getIt<GetDisciplinesUseCase>(),
        watchDisciplinesSummaryUseCase: getIt<WatchDisciplinesSummaryUseCase>(),
      ),
    );
    getIt.registerFactoryParam<DisciplineBloc, DisciplineEntity?, void>(
      (initialDiscipline, _) => DisciplineBloc(
        addDisciplineUseCase: getIt<AddDisciplineUseCase>(),
        updateDisciplineUseCase: getIt<UpdateDisciplineUseCase>(),
        deleteDisciplineUseCase: getIt<DeleteDisciplineUseCase>(),
        initialDiscipline: initialDiscipline,
      ),
    );
  }
}
