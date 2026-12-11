import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class AddDisciplineUseCase {
  final DisciplinesRepository repository;

  AddDisciplineUseCase({required this.repository});

  Future<void> call(DisciplineEntity discipline) async =>
      repository.addDiscipline(discipline);
}
