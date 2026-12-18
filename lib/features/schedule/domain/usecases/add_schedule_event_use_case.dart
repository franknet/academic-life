import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';

class AddScheduleEventUseCase {
  final ScheduleRepository repository;

  AddScheduleEventUseCase({required this.repository});

  Future<void> call(ScheduleEventEntity event) => repository.addEvent(event);
}
