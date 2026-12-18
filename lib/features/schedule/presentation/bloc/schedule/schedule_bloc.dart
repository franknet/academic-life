import 'dart:async';

import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_events_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_summary_use_case.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_state.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final WatchScheduleEventsUseCase watchScheduleEventsUseCase;
  final WatchScheduleSummaryUseCase watchScheduleSummaryUseCase;

  StreamSubscription<List<ScheduleEventEntity>>? _eventsSub;
  StreamSubscription<ScheduleSummaryEntity?>? _summarySub;

  ScheduleBloc({
    required this.watchScheduleEventsUseCase,
    required this.watchScheduleSummaryUseCase,
    DateTime? initialDate,
  }) : super(_initialState(initialDate)) {
    on<ScheduleInitializedEvent>(_onInitialized);
    on<ScheduleEventsUpdatedEvent>(_onEventsUpdated);
    on<ScheduleSummaryUpdatedEvent>(_onSummaryUpdated);
    on<ScheduleStreamErrorEvent>(_onStreamError);
    on<ScheduleViewModeChangedEvent>(_onViewModeChanged);
    on<ScheduleDateSelectedEvent>(_onDateSelected);
    on<SchedulePeriodNavigatedEvent>(_onPeriodNavigated);
    on<ScheduleFeedbackClearedEvent>(_onFeedbackCleared);
  }

  static ScheduleState _initialState(DateTime? initialDate) {
    final now = initialDate ?? DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final month = DateTime(now.year, now.month);
    return ScheduleState(selectedDate: day, focusedMonth: month);
  }

  Future<void> _onInitialized(
    ScheduleInitializedEvent event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(state.copyWith(status: SchedulePageStatus.loading, clearError: true));

    await _eventsSub?.cancel();
    await _summarySub?.cancel();

    _eventsSub = watchScheduleEventsUseCase().listen(
      (events) => add(ScheduleEventsUpdatedEvent(events)),
      onError: (Object error) {
        if (error is ScheduleException) {
          add(
            ScheduleStreamErrorEvent(
              ScheduleUiError.fromException(error.type),
              message: error.message,
            ),
          );
        } else {
          add(
            ScheduleStreamErrorEvent(
              ScheduleUiError.loadFailed,
              message: error.toString(),
            ),
          );
        }
      },
    );

    _summarySub = watchScheduleSummaryUseCase().listen(
      (summary) => add(ScheduleSummaryUpdatedEvent(summary)),
      onError: (_) {},
    );
  }

  void _onEventsUpdated(
    ScheduleEventsUpdatedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    emit(
      state.copyWith(
        status: SchedulePageStatus.loaded,
        events: event.events,
        clearError: true,
      ),
    );
  }

  void _onSummaryUpdated(
    ScheduleSummaryUpdatedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    if (event.summary == null) {
      emit(state.copyWith(clearSummary: true));
      return;
    }
    emit(state.copyWith(summary: event.summary));
  }

  void _onStreamError(
    ScheduleStreamErrorEvent event,
    Emitter<ScheduleState> emit,
  ) {
    emit(
      state.copyWith(
        status: SchedulePageStatus.error,
        error: event.error,
        errorMessage: event.message,
      ),
    );
  }

  void _onViewModeChanged(
    ScheduleViewModeChangedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    emit(state.copyWith(viewMode: event.viewMode));
  }

  void _onDateSelected(
    ScheduleDateSelectedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    final day = DateTime(event.date.year, event.date.month, event.date.day);
    emit(
      state.copyWith(
        selectedDate: day,
        focusedMonth: DateTime(day.year, day.month),
      ),
    );
  }

  void _onPeriodNavigated(
    SchedulePeriodNavigatedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    if (event.direction == ScheduleNavigationDirection.today) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      emit(
        state.copyWith(
          selectedDate: today,
          focusedMonth: DateTime(today.year, today.month),
        ),
      );
      return;
    }

    final delta = event.direction == ScheduleNavigationDirection.next ? 1 : -1;

    switch (state.viewMode) {
      case ScheduleViewMode.month:
        final nextMonth = DateTime(
          state.focusedMonth.year,
          state.focusedMonth.month + delta,
        );
        final lastDayOfMonth = DateTime(
          nextMonth.year,
          nextMonth.month + 1,
          0,
        ).day;
        final clampedDay = state.selectedDate.day.clamp(1, lastDayOfMonth);
        emit(
          state.copyWith(
            focusedMonth: nextMonth,
            selectedDate: DateTime(nextMonth.year, nextMonth.month, clampedDay),
          ),
        );
      case ScheduleViewMode.week:
        final nextDate = state.selectedDate.add(Duration(days: 7 * delta));
        emit(
          state.copyWith(
            selectedDate: nextDate,
            focusedMonth: DateTime(nextDate.year, nextDate.month),
          ),
        );
      case ScheduleViewMode.day:
        final nextDate = state.selectedDate.add(Duration(days: delta));
        emit(
          state.copyWith(
            selectedDate: nextDate,
            focusedMonth: DateTime(nextDate.year, nextDate.month),
          ),
        );
    }
  }

  void _onFeedbackCleared(
    ScheduleFeedbackClearedEvent event,
    Emitter<ScheduleState> emit,
  ) {
    emit(state.copyWith(clearError: true));
  }

  @override
  Future<void> close() async {
    await _eventsSub?.cancel();
    await _summarySub?.cancel();
    return super.close();
  }
}
