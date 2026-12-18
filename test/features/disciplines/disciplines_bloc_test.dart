import 'dart:async';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/watch_disciplines_summary_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeDisciplinesRepository implements DisciplinesRepository {
  final StreamController<List<DisciplineEntity>> disciplinesController =
      StreamController<List<DisciplineEntity>>.broadcast();
  final StreamController<DisciplinesSummaryEntity?> summaryController =
      StreamController<DisciplinesSummaryEntity?>.broadcast();

  @override
  Future<void> importDisciplines(dynamic payload) async {}

  @override
  Stream<List<DisciplineEntity>> getDisciplines() =>
      disciplinesController.stream;

  @override
  Stream<DisciplinesSummaryEntity?> watchSummary() => summaryController.stream;

  @override
  Future<void> addDiscipline(DisciplineEntity discipline) async {}

  @override
  Future<void> updateDiscipline(DisciplineEntity discipline) async {}

  @override
  Future<void> deleteDiscipline(String id) async {}

  Future<void> dispose() async {
    await disciplinesController.close();
    await summaryController.close();
  }
}

void main() {
  late _FakeDisciplinesRepository repo;
  late DisciplinesBloc bloc;

  setUp(() {
    repo = _FakeDisciplinesRepository();
    bloc = DisciplinesBloc(
      getDisciplinesUseCase: GetDisciplinesUseCase(repository: repo),
      watchDisciplinesSummaryUseCase: WatchDisciplinesSummaryUseCase(
        repository: repo,
      ),
    );
  });

  tearDown(() async {
    await bloc.close();
    await repo.dispose();
  });

  test(
    'streams disciplines and server summary, and filters view without computing stats',
    () async {
      bloc.add(const DisciplinesFetchEvent());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.status, DisciplinesPageStatus.loading);

      final items = [
        const DisciplineEntity(
          id: '1',
          code: 'MAT011',
          name: 'Cálculo I',
          professor: 'Prof. Ana',
          semester: '2026.1',
          status: 'attention',
          statusLabel: 'Em atenção',
        ),
        const DisciplineEntity(
          id: '2',
          code: 'FIS101',
          name: 'Física Geral',
          professor: 'Prof. Carlos',
          semester: '2026.1',
          status: 'approved',
          statusLabel: 'Aprovada',
        ),
      ];
      const summary = DisciplinesSummaryEntity(
        averageLabel: '8.7',
        currentSemesterLabel: '2026.1',
        filters: [
          DisciplineFilterOptionEntity(key: 'all', label: 'Todas', count: 2),
          DisciplineFilterOptionEntity(
            key: 'attention',
            label: 'Em atenção',
            count: 1,
          ),
        ],
      );

      repo.disciplinesController.add(items);
      repo.summaryController.add(summary);
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.status, DisciplinesPageStatus.loaded);
      expect(bloc.state.disciplines.length, 2);
      expect(bloc.state.filteredDisciplines.length, 2);
      expect(bloc.state.summary?.averageLabel, '8.7');
      expect(bloc.state.summary?.currentSemesterLabel, '2026.1');

      bloc.add(const DisciplinesFilterChangedEvent('attention'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filteredDisciplines.map((e) => e.id).toList(), ['1']);

      bloc.add(const DisciplinesFilterChangedEvent('all'));
      bloc.add(const DisciplinesSearchChangedEvent('carlos'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filteredDisciplines.map((e) => e.id).toList(), ['2']);
    },
  );

  test('propagates backend stream error to state', () async {
    bloc.add(const DisciplinesFetchEvent());
    await Future<void>.delayed(Duration.zero);

    repo.disciplinesController.addError(
      const DisciplineException(
        DisciplineErrorType.unauthenticated,
        message: 'Usuário não autenticado.',
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, DisciplinesPageStatus.error);
    expect(bloc.state.error, DisciplineUiError.unauthenticated);
    expect(bloc.state.errorMessage, 'Usuário não autenticado.');
  });
}
