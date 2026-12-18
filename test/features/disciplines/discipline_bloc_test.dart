import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/add_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/delete_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/update_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeDisciplineWriteRepository implements DisciplinesRepository {
  final List<DisciplineEntity> added = [];
  final List<DisciplineEntity> updated = [];
  final List<String> deletedIds = [];
  String? serverErrorOnSave;
  String? serverErrorOnDelete;

  @override
  Future<void> importDisciplines(dynamic payload) async {}

  @override
  Stream<List<DisciplineEntity>> getDisciplines() => const Stream.empty();

  @override
  Stream<DisciplinesSummaryEntity?> watchSummary() => const Stream.empty();

  @override
  Future<void> addDiscipline(DisciplineEntity discipline) async {
    if (serverErrorOnSave != null) {
      throw DisciplineException(
        DisciplineErrorType.saveFailed,
        message: serverErrorOnSave,
      );
    }
    added.add(discipline);
  }

  @override
  Future<void> updateDiscipline(DisciplineEntity discipline) async {
    if (serverErrorOnSave != null) {
      throw DisciplineException(
        DisciplineErrorType.updateFailed,
        message: serverErrorOnSave,
      );
    }
    updated.add(discipline);
  }

  @override
  Future<void> deleteDiscipline(String id) async {
    if (serverErrorOnDelete != null) {
      throw DisciplineException(
        DisciplineErrorType.deleteFailed,
        message: serverErrorOnDelete,
      );
    }
    deletedIds.add(id);
  }
}

DisciplineBloc _buildBloc(
  _FakeDisciplineWriteRepository repo, {
  DisciplineEntity? initialDiscipline,
}) {
  return DisciplineBloc(
    addDisciplineUseCase: AddDisciplineUseCase(repository: repo),
    updateDisciplineUseCase: UpdateDisciplineUseCase(repository: repo),
    deleteDisciplineUseCase: DeleteDisciplineUseCase(repository: repo),
    initialDiscipline: initialDiscipline,
  );
}

void main() {
  late _FakeDisciplineWriteRepository repo;

  setUp(() {
    repo = _FakeDisciplineWriteRepository();
  });

  test(
    'starts with empty raw defaults and forwards raw payload without client validation',
    () async {
      final bloc = _buildBloc(repo);

      expect(bloc.state.disciplineName, '');
      expect(bloc.state.semester, '');
      expect(bloc.state.workloadHours, '');
      expect(bloc.state.absenceLimit, '');
      expect(bloc.state.minimumGrade, '');
      expect(bloc.state.gradingSystem, '');
      expect(bloc.state.scheduleTimes, isEmpty);

      // Forward empty payload directly so the server validates required fields.
      bloc.add(const DisciplineSaveEvent());
      await Future<void>.delayed(Duration.zero);

      expect(repo.added.length, 1);
      expect(repo.added.single.name, '');
      expect(bloc.state.status, DisciplinePageStatus.success);
      await bloc.close();
    },
  );

  test(
    'handles grade add, edit, delete and update save on existing discipline',
    () async {
      const initial = DisciplineEntity(
        id: 'd-1',
        userId: 'uid-1',
        code: 'COMP101',
        name: 'Algoritmos',
        professor: 'Prof. Marcos',
        semester: '2026.1',
        minimumGrade: '7.0',
        gradingSystem: 'weighted',
      );
      final bloc = _buildBloc(repo, initialDiscipline: initial);

      const grade = GradeEntity(
        code: 'g-1',
        label: 'P1',
        grade: '8.5',
        weight: '40%',
        type: 'exam',
      );
      bloc.add(const DisciplineAddGradeEvent(grade: grade));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.grades, [grade]);

      final edited = grade.copyWith(grade: '9.0');
      bloc.add(DisciplineGradeEditEvent(index: 0, grade: edited));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.grades.single.grade, '9.0');

      bloc.add(const DisciplineMinimumGradeChangeEvent(text: '6.5'));
      bloc.add(const DisciplineSaveEvent());
      await Future<void>.delayed(Duration.zero);

      expect(repo.updated.length, 1);
      expect(repo.updated.single.id, 'd-1');
      expect(repo.updated.single.minimumGrade, '6.5');
      expect(bloc.state.status, DisciplinePageStatus.success);

      bloc.add(const DisciplineGradeDeleteEvent(code: 'g-1'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.grades, isEmpty);

      bloc.add(const DisciplineDeleteEvent());
      await Future<void>.delayed(Duration.zero);
      expect(repo.deletedIds, ['d-1']);
      expect(bloc.state.status, DisciplinePageStatus.deleted);

      await bloc.close();
    },
  );

  test('propagates backend validation and error messages on save/delete', () async {
    const initial = DisciplineEntity(
      id: 'd-1',
      code: 'MAT011',
      name: '',
      professor: '',
      semester: '',
    );
    final bloc = _buildBloc(repo, initialDiscipline: initial);

    repo.serverErrorOnSave = 'Nome da disciplina é obrigatório no servidor.';
    bloc.add(const DisciplineSaveEvent());
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, DisciplinePageStatus.error);
    expect(bloc.state.error, DisciplineUiError.updateFailed);
    expect(
      bloc.state.errorMessage,
      'Nome da disciplina é obrigatório no servidor.',
    );

    bloc.add(const DisciplineFeedbackClearedEvent());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.error, isNull);
    expect(bloc.state.errorMessage, isNull);

    repo.serverErrorOnDelete = 'Disciplina vinculada a notas bloqueadas.';
    bloc.add(const DisciplineDeleteEvent());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.status, DisciplinePageStatus.error);
    expect(bloc.state.error, DisciplineUiError.deleteFailed);
    expect(
      bloc.state.errorMessage,
      'Disciplina vinculada a notas bloqueadas.',
    );

    await bloc.close();
  });
}
