import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:equatable/equatable.dart';

enum ScheduleNavigationDirection { previous, next, today }

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object?> get props => [];
}

class ScheduleInitializedEvent extends ScheduleEvent {
  const ScheduleInitializedEvent();
}

class ScheduleEventsUpdatedEvent extends ScheduleEvent {
  final List<ScheduleEventEntity> events;

  const ScheduleEventsUpdatedEvent(this.events);

  @override
  List<Object?> get props => [events];
}

class ScheduleSummaryUpdatedEvent extends ScheduleEvent {
  final ScheduleSummaryEntity? summary;

  const ScheduleSummaryUpdatedEvent(this.summary);

  @override
  List<Object?> get props => [summary];
}

class ScheduleStreamErrorEvent extends ScheduleEvent {
  final ScheduleUiError error;
  final String? message;

  const ScheduleStreamErrorEvent(this.error, {this.message});

  @override
  List<Object?> get props => [error, message];
}

class ScheduleViewModeChangedEvent extends ScheduleEvent {
  final ScheduleViewMode viewMode;

  const ScheduleViewModeChangedEvent(this.viewMode);

  @override
  List<Object?> get props => [viewMode];
}

class ScheduleDateSelectedEvent extends ScheduleEvent {
  final DateTime date;

  const ScheduleDateSelectedEvent(this.date);

  @override
  List<Object?> get props => [date];
}

class SchedulePeriodNavigatedEvent extends ScheduleEvent {
  final ScheduleNavigationDirection direction;

  const SchedulePeriodNavigatedEvent(this.direction);

  @override
  List<Object?> get props => [direction];
}

class ScheduleFeedbackClearedEvent extends ScheduleEvent {
  const ScheduleFeedbackClearedEvent();
}
