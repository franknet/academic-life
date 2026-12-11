import 'package:academic_life/features/disciplines/domain/repository.dart';

class DeleteDisciplineUseCase {
  final DisciplinesRepository repository;

  DeleteDisciplineUseCase({required this.repository});

  Future<void> call(String id) async => repository.deleteDiscipline(id);
}
