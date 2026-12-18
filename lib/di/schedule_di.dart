import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/schedule/data/datasources/schedule_database.dart';
import 'package:academic_life/features/schedule/data/repository_impl.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';
import 'package:academic_life/features/schedule/domain/usecases/add_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/delete_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/update_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_events_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_summary_use_case.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_params.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:get_it/get_it.dart';

class ScheduleDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<ScheduleDatabase>(
      () => ScheduleDatabase(authDataSource: getIt<AuthFirebaseDataSource>()),
    );

    // Repositories
    getIt.registerLazySingleton<ScheduleRepository>(
      () => ScheduleRepositoryImpl(scheduleDatabase: getIt<ScheduleDatabase>()),
    );

    // Use Cases
    getIt.registerLazySingleton<WatchScheduleEventsUseCase>(
      () => WatchScheduleEventsUseCase(repository: getIt<ScheduleRepository>()),
    );
    getIt.registerLazySingleton<WatchScheduleSummaryUseCase>(
      () => WatchScheduleSummaryUseCase(
        repository: getIt<ScheduleRepository>(),
      ),
    );
    getIt.registerLazySingleton<AddScheduleEventUseCase>(
      () => AddScheduleEventUseCase(repository: getIt<ScheduleRepository>()),
    );
    getIt.registerLazySingleton<UpdateScheduleEventUseCase>(
      () => UpdateScheduleEventUseCase(repository: getIt<ScheduleRepository>()),
    );
    getIt.registerLazySingleton<DeleteScheduleEventUseCase>(
      () => DeleteScheduleEventUseCase(repository: getIt<ScheduleRepository>()),
    );

    // BLoCs
    getIt.registerFactory<ScheduleBloc>(
      () => ScheduleBloc(
        watchScheduleEventsUseCase: getIt<WatchScheduleEventsUseCase>(),
        watchScheduleSummaryUseCase: getIt<WatchScheduleSummaryUseCase>(),
      ),
    );
    getIt.registerFactoryParam<
      ScheduleEventFormBloc,
      ScheduleEventFormParams?,
      void
    >(
      (params, _) => ScheduleEventFormBloc(
        addScheduleEventUseCase: getIt<AddScheduleEventUseCase>(),
        updateScheduleEventUseCase: getIt<UpdateScheduleEventUseCase>(),
        deleteScheduleEventUseCase: getIt<DeleteScheduleEventUseCase>(),
        getDisciplinesUseCase: getIt<GetDisciplinesUseCase>(),
        watchPaymentsUseCase: getIt<WatchPaymentsUseCase>(),
        params: params,
      ),
    );
  }
}
