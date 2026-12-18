import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class WatchDisciplinesSummaryUseCase {
  final DisciplinesRepository repository;

  WatchDisciplinesSummaryUseCase({required this.repository});

  Stream<DisciplinesSummaryEntity?> call() => repository.watchSummary();
}
