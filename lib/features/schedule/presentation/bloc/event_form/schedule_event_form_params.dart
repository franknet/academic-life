import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';

class ScheduleEventFormParams {
  final ScheduleEventEntity? initialEvent;
  final DateTime? initialDate;

  const ScheduleEventFormParams({this.initialEvent, this.initialDate});
}
