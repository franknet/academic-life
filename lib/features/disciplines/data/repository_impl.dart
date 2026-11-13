import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class DisciplineRepositoryImpl implements DisciplinesRepository {
  final DisciplinesApi disciplinesApi;

  DisciplineRepositoryImpl({required this.disciplinesApi});

  @override
  Future<List<DisciplineEntity>> getDisciplines() async {
    final response = await disciplinesApi.getDisciplines();
    return response.map((discipline) => discipline.toEntity()).toList();
  }
}
