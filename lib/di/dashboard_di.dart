import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/dashboard/data/datasources/dashboard_database.dart';
import 'package:academic_life/features/dashboard/data/repository_impl.dart';
import 'package:academic_life/features/dashboard/domain/repository.dart';
import 'package:academic_life/features/dashboard/domain/usecases/get_dashboard_user_name_use_case.dart';
import 'package:academic_life/features/dashboard/domain/usecases/watch_dashboard_summary_use_case.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:get_it/get_it.dart';

class DashboardDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<DashboardDatabase>(
      () => DashboardDatabase(authDataSource: getIt<AuthFirebaseDataSource>()),
    );

    // Repositories
    getIt.registerLazySingleton<DashboardRepository>(
      () => DashboardRepositoryImpl(
        dashboardDatabase: getIt<DashboardDatabase>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<WatchDashboardSummaryUseCase>(
      () => WatchDashboardSummaryUseCase(
        repository: getIt<DashboardRepository>(),
      ),
    );
    getIt.registerLazySingleton<GetDashboardUserNameUseCase>(
      () =>
          GetDashboardUserNameUseCase(repository: getIt<DashboardRepository>()),
    );

    // BLoCs
    getIt.registerFactory<DashboardBloc>(
      () => DashboardBloc(
        watchDashboardSummaryUseCase: getIt<WatchDashboardSummaryUseCase>(),
        getDashboardUserNameUseCase: getIt<GetDashboardUserNameUseCase>(),
      ),
    );
  }
}
