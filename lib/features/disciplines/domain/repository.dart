import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

abstract class DisciplinesRepository {
  Future<List<DisciplineEntity>> getDisciplines();
}
