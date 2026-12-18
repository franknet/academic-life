import 'package:academic_life/features/schedule/data/datasources/schedule_database.dart';
import 'package:academic_life/features/schedule/data/models/schedule_event_model.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleDatabase scheduleDatabase;

  ScheduleRepositoryImpl({required this.scheduleDatabase});

  @override
  Stream<List<ScheduleEventEntity>> watchEvents() {
    return scheduleDatabase.watchEvents().map(
      (models) => models.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Stream<ScheduleSummaryEntity?> watchSummary() {
    return scheduleDatabase.watchSummary().map((model) => model?.toEntity());
  }

  @override
  Future<void> addEvent(ScheduleEventEntity event) {
    return scheduleDatabase.addEvent(ScheduleEventModel.fromEntity(event));
  }

  @override
  Future<void> updateEvent(ScheduleEventEntity event) {
    return scheduleDatabase.updateEvent(ScheduleEventModel.fromEntity(event));
  }

  @override
  Future<void> deleteEvent(String id) {
    return scheduleDatabase.deleteEvent(id);
  }
}
