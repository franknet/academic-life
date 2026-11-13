import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/data/repository_impl.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:get_it/get_it.dart';

/// Manager for registering and resolving dependencies with GetIt.
class DependenciesManager {
  static final GetIt _getIt = GetIt.instance;

  static GetIt get getIt => _getIt;

  static T get<T extends Object>() => _getIt<T>();

  static void init() {
    // Core
    _getIt.registerLazySingleton<HttpClient>(() => HttpClientDio());

    // Disciplines Feature
    _registerDisciplinesDependencies();
  }

  static void _registerDisciplinesDependencies() {
    // Data Sources
    _getIt.registerLazySingleton<DisciplinesApi>(
      () => DisciplinesApi(client: _getIt<HttpClient>()),
    );

    // Repositories
    _getIt.registerLazySingleton<DisciplinesRepository>(
      () => DisciplineRepositoryImpl(disciplinesApi: _getIt<DisciplinesApi>()),
    );

    // Use Cases
    _getIt.registerLazySingleton<GetDisciplinesUseCase>(
      () => GetDisciplinesUseCase(repository: _getIt<DisciplinesRepository>()),
    );

    // BLoCs
    _getIt.registerFactory<DisciplinesBloc>(() => DisciplinesBloc());
    _getIt.registerFactory<DisciplineBloc>(() => DisciplineBloc());
  }
}

