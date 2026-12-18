import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';

class WatchScheduleEventsUseCase {
  final ScheduleRepository repository;

  WatchScheduleEventsUseCase({required this.repository});

  Stream<List<ScheduleEventEntity>> call() => repository.watchEvents();
}
