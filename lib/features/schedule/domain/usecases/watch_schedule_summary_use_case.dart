import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';

class WatchScheduleSummaryUseCase {
  final ScheduleRepository repository;

  WatchScheduleSummaryUseCase({required this.repository});

  Stream<ScheduleSummaryEntity?> call() => repository.watchSummary();
}
