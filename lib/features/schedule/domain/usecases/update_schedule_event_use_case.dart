import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';

class UpdateScheduleEventUseCase {
  final ScheduleRepository repository;

  UpdateScheduleEventUseCase({required this.repository});

  Future<void> call(ScheduleEventEntity event) => repository.updateEvent(event);
}
