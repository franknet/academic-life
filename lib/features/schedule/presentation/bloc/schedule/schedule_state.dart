import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum SchedulePageStatus { initial, loading, loaded, error }

@immutable
class ScheduleState extends Equatable {
  final SchedulePageStatus status;
  final List<ScheduleEventEntity> events;
  final ScheduleSummaryEntity? summary;
  final ScheduleViewMode viewMode;
  final DateTime selectedDate;
  final DateTime focusedMonth;
  final ScheduleUiError? error;
  final String? errorMessage;

  const ScheduleState({
    this.status = SchedulePageStatus.initial,
    this.events = const [],
    this.summary,
    this.viewMode = ScheduleViewMode.month,
    required this.selectedDate,
    required this.focusedMonth,
    this.error,
    this.errorMessage,
  });

  List<ScheduleEventEntity> eventsForDate(DateTime date) {
    final target = DateTime(date.year, date.month, date.day);
    final result = events.where((event) {
      final parsed = event.parsedStartDate;
      if (parsed == null) return false;
      final eventDay = DateTime(parsed.year, parsed.month, parsed.day);
      return eventDay == target;
    }).toList();
    result.sort((a, b) => a.startAt.compareTo(b.startAt));
    return result;
  }

  List<ScheduleEventEntity> eventsForWeek(DateTime anchorDate) {
    final normalized = DateTime(
      anchorDate.year,
      anchorDate.month,
      anchorDate.day,
    );
    final sundayOffset = normalized.weekday % 7;
    final weekStart = normalized.subtract(Duration(days: sundayOffset));
    final weekEnd = weekStart.add(const Duration(days: 7));

    final result = events.where((event) {
      final parsed = event.parsedStartDate;
      if (parsed == null) return false;
      final eventDay = DateTime(parsed.year, parsed.month, parsed.day);
      return !eventDay.isBefore(weekStart) && eventDay.isBefore(weekEnd);
    }).toList();
    result.sort((a, b) => a.startAt.compareTo(b.startAt));
    return result;
  }

  ScheduleState copyWith({
    SchedulePageStatus? status,
    List<ScheduleEventEntity>? events,
    ScheduleSummaryEntity? summary,
    bool clearSummary = false,
    ScheduleViewMode? viewMode,
    DateTime? selectedDate,
    DateTime? focusedMonth,
    ScheduleUiError? error,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ScheduleState(
      status: status ?? this.status,
      events: events ?? this.events,
      summary: clearSummary ? null : (summary ?? this.summary),
      viewMode: viewMode ?? this.viewMode,
      selectedDate: selectedDate ?? this.selectedDate,
      focusedMonth: focusedMonth ?? this.focusedMonth,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    events,
    summary,
    viewMode,
    selectedDate,
    focusedMonth,
    error,
    errorMessage,
  ];
}
