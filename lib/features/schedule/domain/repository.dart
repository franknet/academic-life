import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';

abstract class ScheduleRepository {
  Stream<List<ScheduleEventEntity>> watchEvents();

  Stream<ScheduleSummaryEntity?> watchSummary();

  Future<void> addEvent(ScheduleEventEntity event);

  Future<void> updateEvent(ScheduleEventEntity event);

  Future<void> deleteEvent(String id);
}
