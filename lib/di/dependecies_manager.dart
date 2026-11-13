import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/di/disciplines_di.dart';
import 'package:get_it/get_it.dart';

/// Manager for registering and resolving dependencies with GetIt.
class DependenciesManager {
  static final instance = DependenciesManager();

  final GetIt _getIt = GetIt.instance;

  T get<T extends Object>() => _getIt<T>();

  void init() {
    // Core
    _getIt.registerLazySingleton<HttpClient>(() => HttpClientDio());

    // Disciplines Feature
    DisciplinesDI.register(_getIt);
  }
}
