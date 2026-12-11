import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

abstract class DisciplinesRepository {
  Future<void> importDisciplines(dynamic payload);
  Stream<List<DisciplineEntity>> getDisciplines();
  Future<void> addDiscipline(DisciplineEntity discipline);
  Future<void> updateDiscipline(DisciplineEntity discipline);
  Future<void> deleteDiscipline(String id);
}
