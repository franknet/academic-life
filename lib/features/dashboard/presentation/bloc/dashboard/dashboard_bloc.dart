import 'dart:async';

import 'package:academic_life/features/dashboard/domain/entities/dashboard_exception.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/domain/usecases/get_dashboard_user_name_use_case.dart';
import 'package:academic_life/features/dashboard/domain/usecases/watch_dashboard_summary_use_case.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_state.dart';
import 'package:academic_life/features/dashboard/presentation/l10n/dashboard_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final WatchDashboardSummaryUseCase watchDashboardSummaryUseCase;
  final GetDashboardUserNameUseCase getDashboardUserNameUseCase;

  StreamSubscription<DashboardSummaryEntity?>? _summarySub;

  DashboardBloc({
    required this.watchDashboardSummaryUseCase,
    required this.getDashboardUserNameUseCase,
  }) : super(const DashboardState()) {
    on<DashboardInitializedEvent>(_onInitialized);
    on<DashboardSummaryUpdatedEvent>(_onSummaryUpdated);
    on<DashboardStreamErrorEvent>(_onStreamError);
  }

  Future<void> _onInitialized(
    DashboardInitializedEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      state.copyWith(
        status: DashboardPageStatus.loading,
        fallbackUserName: getDashboardUserNameUseCase(),
        clearError: true,
      ),
    );

    await _summarySub?.cancel();

    _summarySub = watchDashboardSummaryUseCase().listen(
      (summary) => add(DashboardSummaryUpdatedEvent(summary)),
      onError: (Object error) {
        if (error is DashboardException) {
          add(
            DashboardStreamErrorEvent(
              DashboardUiError.fromException(error.type),
              message: error.message,
            ),
          );
        } else {
          add(
            DashboardStreamErrorEvent(
              DashboardUiError.loadFailed,
              message: error.toString(),
            ),
          );
        }
      },
    );
  }

  void _onSummaryUpdated(
    DashboardSummaryUpdatedEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (event.summary == null) {
      emit(
        state.copyWith(
          status: DashboardPageStatus.loaded,
          clearSummary: true,
          clearError: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: DashboardPageStatus.loaded,
        summary: event.summary,
        clearError: true,
      ),
    );
  }

  void _onStreamError(
    DashboardStreamErrorEvent event,
    Emitter<DashboardState> emit,
  ) {
    emit(
      state.copyWith(
        status: DashboardPageStatus.error,
        error: event.error,
        errorMessage: event.message,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _summarySub?.cancel();
    return super.close();
  }
}
