import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_database.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class DisciplineRepositoryImpl implements DisciplinesRepository {
  final DisciplinesApi disciplinesApi;
  final DisciplinesDatabase disciplinesDatabase;

  DisciplineRepositoryImpl({
    required this.disciplinesApi,
    required this.disciplinesDatabase,
  });

  @override
  Future<void> importDisciplines(dynamic payload) async {
    await disciplinesApi.importDisciplines(payload);
  }

  @override
  Stream<List<DisciplineEntity>> getDisciplines() {
    return disciplinesDatabase.getDisciplines().map(
      (m) => m.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Stream<DisciplinesSummaryEntity?> watchSummary() {
    return disciplinesDatabase.watchSummary().map(
      (model) => model?.toEntity(),
    );
  }

  @override
  Future<void> addDiscipline(DisciplineEntity discipline) {
    return disciplinesDatabase.addDiscipline(
      DisciplineModel.fromEntity(discipline),
    );
  }

  @override
  Future<void> deleteDiscipline(String id) {
    return disciplinesDatabase.deleteDiscipline(id);
  }

  @override
  Future<void> updateDiscipline(DisciplineEntity discipline) {
    return disciplinesDatabase.updateDiscipline(
      DisciplineModel.fromEntity(discipline),
    );
  }
}
