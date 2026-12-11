import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class UpdateDisciplineUseCase {
  final DisciplinesRepository repository;

  UpdateDisciplineUseCase({required this.repository});

  Future<void> call(DisciplineEntity discipline) async =>
      repository.updateDiscipline(discipline);
}
