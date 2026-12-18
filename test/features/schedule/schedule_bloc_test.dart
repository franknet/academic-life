import 'dart:async';

import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_events_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/watch_schedule_summary_use_case.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_state.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeScheduleRepository implements ScheduleRepository {
  final StreamController<List<ScheduleEventEntity>> eventsController =
      StreamController<List<ScheduleEventEntity>>.broadcast();
  final StreamController<ScheduleSummaryEntity?> summaryController =
      StreamController<ScheduleSummaryEntity?>.broadcast();

  @override
  Stream<List<ScheduleEventEntity>> watchEvents() => eventsController.stream;

  @override
  Stream<ScheduleSummaryEntity?> watchSummary() => summaryController.stream;

  @override
  Future<void> addEvent(ScheduleEventEntity event) async {}

  @override
  Future<void> updateEvent(ScheduleEventEntity event) async {}

  @override
  Future<void> deleteEvent(String id) async {}

  Future<void> dispose() async {
    await eventsController.close();
    await summaryController.close();
  }
}

void main() {
  late _FakeScheduleRepository repo;
  late ScheduleBloc bloc;

  setUp(() {
    repo = _FakeScheduleRepository();
    bloc = ScheduleBloc(
      watchScheduleEventsUseCase: WatchScheduleEventsUseCase(repository: repo),
      watchScheduleSummaryUseCase: WatchScheduleSummaryUseCase(
        repository: repo,
      ),
      initialDate: DateTime(2026, 12, 10),
    );
  });

  tearDown(() async {
    await bloc.close();
    await repo.dispose();
  });

  test(
    'streams events and summary and supports view switching and period navigation',
    () async {
      bloc.add(const ScheduleInitializedEvent());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.status, SchedulePageStatus.loading);

      final events = [
        const ScheduleEventEntity(
          id: '1',
          title: 'Prova P2',
          startAt: '2026-12-10T08:30',
          endAt: '2026-12-10T10:30',
        ),
        const ScheduleEventEntity(
          id: '2',
          title: 'Entrega Artigo',
          startAt: '2026-12-12T18:00',
          endAt: '2026-12-12T19:00',
        ),
      ];
      const summary = ScheduleSummaryEntity(
        currentSemesterLabel: '2026.2 • 6º Semestre',
        currentSemesterCaption: 'SEMESTRE CORRENTE',
      );

      repo.eventsController.add(events);
      repo.summaryController.add(summary);
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.status, SchedulePageStatus.loaded);
      expect(bloc.state.events.length, 2);
      expect(bloc.state.summary?.currentSemesterLabel, '2026.2 • 6º Semestre');
      expect(bloc.state.eventsForDate(DateTime(2026, 12, 10)).length, 1);
      expect(bloc.state.eventsForWeek(DateTime(2026, 12, 10)).length, 2);

      bloc.add(const ScheduleViewModeChangedEvent(ScheduleViewMode.week));
      bloc.add(
        const SchedulePeriodNavigatedEvent(ScheduleNavigationDirection.next),
      );
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.viewMode, ScheduleViewMode.week);
      expect(bloc.state.selectedDate, DateTime(2026, 12, 17));
    },
  );

  test('propagates backend stream error to state', () async {
    bloc.add(const ScheduleInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    repo.eventsController.addError(
      const ScheduleException(
        ScheduleErrorType.unauthenticated,
        message: 'Usuário não autenticado.',
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, SchedulePageStatus.error);
    expect(bloc.state.error, ScheduleUiError.unauthenticated);
    expect(bloc.state.errorMessage, 'Usuário não autenticado.');
  });
}
