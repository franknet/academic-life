import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class GetDisciplinesUseCase {
  final DisciplinesRepository repository;

  GetDisciplinesUseCase({required this.repository});

  Future<List<DisciplineEntity>> call() async {
    return repository.getDisciplines();
  }
}
