import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';

abstract class DisciplinesRepository {
  Future<void> importDisciplines(dynamic payload);
  Stream<List<DisciplineEntity>> getDisciplines();
  Stream<DisciplinesSummaryEntity?> watchSummary();
  Future<void> addDiscipline(DisciplineEntity discipline);
  Future<void> updateDiscipline(DisciplineEntity discipline);
  Future<void> deleteDiscipline(String id);
}
