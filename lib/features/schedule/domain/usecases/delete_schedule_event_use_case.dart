import 'package:academic_life/features/schedule/domain/repository.dart';

class DeleteScheduleEventUseCase {
  final ScheduleRepository repository;

  DeleteScheduleEventUseCase({required this.repository});

  Future<void> call(String id) => repository.deleteEvent(id);
}
