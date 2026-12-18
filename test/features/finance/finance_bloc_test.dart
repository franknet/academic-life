import 'dart:async';

import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';
import 'package:academic_life/features/finance/domain/usecases/add_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/delete_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/update_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_finance_summary_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_event.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_state.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeFinanceRepository implements FinanceRepository {
  final StreamController<List<PaymentEntity>> paymentsController =
      StreamController<List<PaymentEntity>>.broadcast();
  final StreamController<FinanceSummaryEntity?> summaryController =
      StreamController<FinanceSummaryEntity?>.broadcast();

  final List<PaymentEntity> addedPayments = [];
  final List<PaymentEntity> updatedPayments = [];
  final List<String> deletedIds = [];
  String? serverErrorOnAdd;

  @override
  Stream<List<PaymentEntity>> watchPayments() => paymentsController.stream;

  @override
  Stream<FinanceSummaryEntity?> watchSummary() => summaryController.stream;

  @override
  Future<void> addPayment(PaymentEntity payment) async {
    if (serverErrorOnAdd != null) {
      throw FinanceException(
        FinanceErrorType.saveFailed,
        message: serverErrorOnAdd,
      );
    }
    addedPayments.add(payment);
  }

  @override
  Future<void> updatePayment(PaymentEntity payment) async {
    updatedPayments.add(payment);
  }

  @override
  Future<void> deletePayment(String id) async {
    deletedIds.add(id);
  }

  Future<void> dispose() async {
    await paymentsController.close();
    await summaryController.close();
  }
}

FinanceBloc _buildBloc(_FakeFinanceRepository repo) {
  return FinanceBloc(
    watchPaymentsUseCase: WatchPaymentsUseCase(repository: repo),
    watchFinanceSummaryUseCase: WatchFinanceSummaryUseCase(repository: repo),
    addPaymentUseCase: AddPaymentUseCase(repository: repo),
    updatePaymentUseCase: UpdatePaymentUseCase(repository: repo),
    deletePaymentUseCase: DeletePaymentUseCase(repository: repo),
  );
}

void main() {
  late _FakeFinanceRepository repo;
  late FinanceBloc bloc;

  setUp(() {
    repo = _FakeFinanceRepository();
    bloc = _buildBloc(repo);
  });

  tearDown(() async {
    await bloc.close();
    await repo.dispose();
  });

  test('streams payments and server summary, and filters view without computing totals', () async {
    bloc.add(const FinanceInitializedEvent());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.status, FinancePageStatus.loading);

    final payments = [
      const PaymentEntity(
        id: '1',
        userId: 'uid-1',
        type: 'CD',
        dueDate: '2026-10-27',
        documentValue: '648.37',
        status: 'DEVE',
        installment: '07/08',
      ),
      const PaymentEntity(
        id: '2',
        userId: 'uid-1',
        type: 'TX',
        dueDate: '2026-07-26',
        documentValue: '5.00',
        status: 'OK',
      ),
    ];
    const summary = FinanceSummaryEntity(
      totalPaidKpi: FinanceKpiEntity(title: 'Total Gasto', value: 'R\$ 5,00'),
    );

    repo.paymentsController.add(payments);
    repo.summaryController.add(summary);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, FinancePageStatus.loaded);
    expect(bloc.state.payments.length, 2);
    expect(bloc.state.filteredPayments.length, 2);
    expect(bloc.state.summary?.totalPaidKpi?.value, 'R\$ 5,00');

    bloc.add(const FinanceFilterChangedEvent('DEVE'));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.filteredPayments.map((e) => e.id).toList(), ['1']);

    bloc.add(const FinanceFilterChangedEvent('all'));
    bloc.add(const FinanceSearchChangedEvent('tx'));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.filteredPayments.map((e) => e.id).toList(), ['2']);
  });

  test('forwards raw add/update/delete payloads directly to backend repository', () async {
    bloc.add(const FinanceInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    // Raw payload (even empty fields) is forwarded without client validation.
    const rawPayment = PaymentEntity(
      userId: '',
      type: 'CD',
      dueDate: '',
      documentValue: '',
      status: 'DEVE',
    );
    bloc.add(const FinancePaymentAddedEvent(rawPayment));
    await Future<void>.delayed(Duration.zero);

    expect(repo.addedPayments, [rawPayment]);
    expect(bloc.state.feedback, FinanceUiFeedback.added);

    const edited = PaymentEntity(
      id: 'p-1',
      userId: 'uid-1',
      type: 'TX',
      dueDate: '2026-11-10',
      documentValue: '15,00',
      status: 'OK',
    );
    bloc.add(const FinancePaymentUpdatedEvent(edited));
    await Future<void>.delayed(Duration.zero);
    expect(repo.updatedPayments, [edited]);
    expect(bloc.state.feedback, FinanceUiFeedback.updated);

    bloc.add(const FinancePaymentDeletedEvent('p-1'));
    await Future<void>.delayed(Duration.zero);
    expect(repo.deletedIds, ['p-1']);
    expect(bloc.state.feedback, FinanceUiFeedback.deleted);
  });

  test('propagates server validation/save error messages from backend', () async {
    bloc.add(const FinanceInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    repo.serverErrorOnAdd = 'Valor do documento inválido no servidor.';
    bloc.add(
      const FinancePaymentAddedEvent(
        PaymentEntity(
          userId: 'uid-1',
          type: 'CD',
          dueDate: '2026-10-27',
          documentValue: '-10',
          status: 'DEVE',
        ),
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.error, FinanceUiError.saveFailed);
    expect(bloc.state.errorMessage, 'Valor do documento inválido no servidor.');
  });
}
