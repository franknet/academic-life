import 'dart:async';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_summary_entity.dart';
import 'package:academic_life/features/schedule/domain/repository.dart';
import 'package:academic_life/features/schedule/domain/usecases/add_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/delete_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/domain/usecases/update_schedule_event_use_case.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_params.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_state.dart';
import 'package:academic_life/features/schedule/presentation/l10n/schedule_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeScheduleWriteRepository implements ScheduleRepository {
  final List<ScheduleEventEntity> added = [];
  final List<ScheduleEventEntity> updated = [];
  final List<String> deletedIds = [];
  String? serverErrorOnSave;
  String? serverErrorOnDelete;

  @override
  Stream<List<ScheduleEventEntity>> watchEvents() => const Stream.empty();

  @override
  Stream<ScheduleSummaryEntity?> watchSummary() => const Stream.empty();

  @override
  Future<void> addEvent(ScheduleEventEntity event) async {
    if (serverErrorOnSave != null) {
      throw ScheduleException(
        ScheduleErrorType.saveFailed,
        message: serverErrorOnSave,
      );
    }
    added.add(event);
  }

  @override
  Future<void> updateEvent(ScheduleEventEntity event) async {
    if (serverErrorOnSave != null) {
      throw ScheduleException(
        ScheduleErrorType.updateFailed,
        message: serverErrorOnSave,
      );
    }
    updated.add(event);
  }

  @override
  Future<void> deleteEvent(String id) async {
    if (serverErrorOnDelete != null) {
      throw ScheduleException(
        ScheduleErrorType.deleteFailed,
        message: serverErrorOnDelete,
      );
    }
    deletedIds.add(id);
  }
}

class _FakeDisciplinesRepository implements DisciplinesRepository {
  final StreamController<List<DisciplineEntity>> controller =
      StreamController<List<DisciplineEntity>>.broadcast();

  @override
  Future<void> importDisciplines(dynamic payload) async {}

  @override
  Stream<List<DisciplineEntity>> getDisciplines() => controller.stream;

  @override
  Stream<DisciplinesSummaryEntity?> watchSummary() => const Stream.empty();

  @override
  Future<void> addDiscipline(DisciplineEntity discipline) async {}

  @override
  Future<void> updateDiscipline(DisciplineEntity discipline) async {}

  @override
  Future<void> deleteDiscipline(String id) async {}

  Future<void> dispose() => controller.close();
}

class _FakeFinanceRepository implements FinanceRepository {
  final StreamController<List<PaymentEntity>> controller =
      StreamController<List<PaymentEntity>>.broadcast();

  @override
  Stream<List<PaymentEntity>> watchPayments() => controller.stream;

  @override
  Stream<PaymentEntity?> watchPayment(String id) => const Stream.empty();

  @override
  Stream<FinanceSummaryEntity?> watchSummary() => const Stream.empty();

  @override
  Future<void> addPayment(PaymentEntity payment) async {}

  @override
  Future<void> updatePayment(PaymentEntity payment) async {}

  @override
  Future<void> deletePayment(String id) async {}

  Future<void> dispose() => controller.close();
}

ScheduleEventFormBloc _buildBloc(
  _FakeScheduleWriteRepository scheduleRepo,
  _FakeDisciplinesRepository disciplinesRepo,
  _FakeFinanceRepository financeRepo, {
  ScheduleEventFormParams? params,
}) {
  return ScheduleEventFormBloc(
    addScheduleEventUseCase: AddScheduleEventUseCase(repository: scheduleRepo),
    updateScheduleEventUseCase: UpdateScheduleEventUseCase(
      repository: scheduleRepo,
    ),
    deleteScheduleEventUseCase: DeleteScheduleEventUseCase(
      repository: scheduleRepo,
    ),
    getDisciplinesUseCase: GetDisciplinesUseCase(repository: disciplinesRepo),
    watchPaymentsUseCase: WatchPaymentsUseCase(repository: financeRepo),
    params: params,
  );
}

void main() {
  late _FakeScheduleWriteRepository scheduleRepo;
  late _FakeDisciplinesRepository disciplinesRepo;
  late _FakeFinanceRepository financeRepo;

  setUp(() {
    scheduleRepo = _FakeScheduleWriteRepository();
    disciplinesRepo = _FakeDisciplinesRepository();
    financeRepo = _FakeFinanceRepository();
  });

  tearDown(() async {
    await disciplinesRepo.dispose();
    await financeRepo.dispose();
  });

  test(
    'streams linkable disciplines/payments and forwards raw payload without client validation',
    () async {
      final bloc = _buildBloc(scheduleRepo, disciplinesRepo, financeRepo);
      bloc.add(const ScheduleEventFormInitializedEvent());
      await Future<void>.delayed(Duration.zero);

      disciplinesRepo.controller.add([
        const DisciplineEntity(
          id: 'd-1',
          code: 'MAT011',
          name: 'Cálculo Numérico',
          professor: 'Prof. Ricardo',
          semester: '2026.2',
        ),
      ]);
      financeRepo.controller.add([
        const PaymentEntity(
          id: 'p-1',
          userId: 'uid-1',
          type: 'CD',
          dueDate: '2026-12-10',
          documentValue: '845.00',
          status: 'DEVE',
        ),
      ]);
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.disciplines.length, 1);
      expect(bloc.state.payments.length, 1);

      bloc.add(
        const ScheduleEventFormLinkTypeChangedEvent(
          ScheduleEventLinkType.discipline,
        ),
      );
      bloc.add(const ScheduleEventFormLinkedDisciplineChangedEvent('d-1'));
      // Forward raw (even empty title/dates) to backend without client validation.
      bloc.add(const ScheduleEventFormSubmittedEvent());
      await Future<void>.delayed(Duration.zero);

      expect(scheduleRepo.added.length, 1);
      expect(scheduleRepo.added.single.title, '');
      expect(
        scheduleRepo.added.single.linkType,
        ScheduleEventLinkType.discipline,
      );
      expect(scheduleRepo.added.single.linkedDisciplineId, 'd-1');
      expect(bloc.state.status, ScheduleEventFormStatus.saved);
      expect(bloc.state.feedback, ScheduleUiFeedback.added);

      await bloc.close();
    },
  );

  test('supports editing, deleting, and propagating server error messages', () async {
    const existing = ScheduleEventEntity(
      id: 'ev-1',
      userId: 'uid-1',
      title: 'Prova P2',
      startAt: '2026-12-10T08:30',
      endAt: '2026-12-10T10:30',
    );
    final bloc = _buildBloc(
      scheduleRepo,
      disciplinesRepo,
      financeRepo,
      params: const ScheduleEventFormParams(initialEvent: existing),
    );
    bloc.add(const ScheduleEventFormInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.isEditing, isTrue);

    scheduleRepo.serverErrorOnSave = 'Data final menor que a data inicial.';
    bloc.add(const ScheduleEventFormSubmittedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, ScheduleEventFormStatus.error);
    expect(bloc.state.error, ScheduleUiError.updateFailed);
    expect(
      bloc.state.errorMessage,
      'Data final menor que a data inicial.',
    );

    scheduleRepo.serverErrorOnSave = null;
    bloc.add(const ScheduleEventFormTitleChangedEvent('Prova P2 Atualizada'));
    bloc.add(const ScheduleEventFormSubmittedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(scheduleRepo.updated.single.title, 'Prova P2 Atualizada');
    expect(bloc.state.status, ScheduleEventFormStatus.saved);
    expect(bloc.state.feedback, ScheduleUiFeedback.updated);

    bloc.add(const ScheduleEventFormDeletedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(scheduleRepo.deletedIds, ['ev-1']);
    expect(bloc.state.status, ScheduleEventFormStatus.deleted);
    expect(bloc.state.feedback, ScheduleUiFeedback.deleted);

    await bloc.close();
  });
}
