import 'dart:async';

import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';
import 'package:academic_life/features/finance/domain/usecases/delete_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/update_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payment_use_case.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_event.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_state.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeFinanceDetailRepository implements FinanceRepository {
  final StreamController<PaymentEntity?> paymentController =
      StreamController<PaymentEntity?>.broadcast();

  final List<PaymentEntity> updatedPayments = [];
  final List<String> deletedIds = [];
  String? watchedId;
  String? serverErrorOnUpdate;
  String? serverErrorOnDelete;

  @override
  Stream<List<PaymentEntity>> watchPayments() => const Stream.empty();

  @override
  Stream<PaymentEntity?> watchPayment(String id) {
    watchedId = id;
    return paymentController.stream;
  }

  @override
  Stream<FinanceSummaryEntity?> watchSummary() => const Stream.empty();

  @override
  Future<void> addPayment(PaymentEntity payment) async {}

  @override
  Future<void> updatePayment(PaymentEntity payment) async {
    if (serverErrorOnUpdate != null) {
      throw FinanceException(
        FinanceErrorType.updateFailed,
        message: serverErrorOnUpdate,
      );
    }
    updatedPayments.add(payment);
  }

  @override
  Future<void> deletePayment(String id) async {
    if (serverErrorOnDelete != null) {
      throw FinanceException(
        FinanceErrorType.deleteFailed,
        message: serverErrorOnDelete,
      );
    }
    deletedIds.add(id);
  }

  Future<void> dispose() async {
    await paymentController.close();
  }
}

const _initialPayment = PaymentEntity(
  id: 'p-1',
  userId: 'uid-1',
  type: 'CD',
  dueDate: '2026-10-27',
  documentValue: '648.37',
  status: 'DEVE',
  installment: '07/08',
);

FinancePaymentDetailBloc _buildBloc(
  _FakeFinanceDetailRepository repo, {
  PaymentEntity initialPayment = _initialPayment,
}) {
  return FinancePaymentDetailBloc(
    initialPayment: initialPayment,
    watchPaymentUseCase: WatchPaymentUseCase(repository: repo),
    updatePaymentUseCase: UpdatePaymentUseCase(repository: repo),
    deletePaymentUseCase: DeletePaymentUseCase(repository: repo),
  );
}

void main() {
  late _FakeFinanceDetailRepository repo;
  late FinancePaymentDetailBloc bloc;

  setUp(() {
    repo = _FakeFinanceDetailRepository();
    bloc = _buildBloc(repo);
  });

  tearDown(() async {
    await bloc.close();
    await repo.dispose();
  });

  test('streams live single-payment updates by document id', () async {
    bloc.add(const FinancePaymentDetailInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(repo.watchedId, 'p-1');
    expect(bloc.state.status, FinancePaymentDetailStatus.loading);

    final updatedFromServer = _initialPayment.copyWith(
      status: 'OK',
      statusLabel: 'Pago',
      paidValue: '648.37',
      paidDate: '2026-10-25',
    );
    repo.paymentController.add(updatedFromServer);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, FinancePaymentDetailStatus.loaded);
    expect(bloc.state.payment, updatedFromServer);
  });

  test('forwards raw update payload and emits updated feedback', () async {
    bloc.add(const FinancePaymentDetailInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    const edited = PaymentEntity(
      id: 'p-1',
      userId: 'uid-1',
      type: 'TX',
      dueDate: '',
      documentValue: '',
      status: 'OK',
    );
    bloc.add(const FinancePaymentDetailUpdatedEvent(edited));
    await Future<void>.delayed(Duration.zero);

    expect(repo.updatedPayments, [edited]);
    expect(bloc.state.status, FinancePaymentDetailStatus.loaded);
    expect(bloc.state.feedback, FinanceUiFeedback.updated);
  });

  test('deletes current payment and transitions to deleted status', () async {
    bloc.add(const FinancePaymentDetailInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    bloc.add(const FinancePaymentDetailDeletedEvent());
    await Future<void>.delayed(Duration.zero);

    expect(repo.deletedIds, ['p-1']);
    expect(bloc.state.status, FinancePaymentDetailStatus.deleted);
    expect(bloc.state.feedback, FinanceUiFeedback.deleted);
  });

  test(
    'transitions to deleted status when payment stream emits null externally',
    () async {
      bloc.add(const FinancePaymentDetailInitializedEvent());
      await Future<void>.delayed(Duration.zero);

      repo.paymentController.add(_initialPayment);
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.status, FinancePaymentDetailStatus.loaded);

      repo.paymentController.add(null);
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.status, FinancePaymentDetailStatus.deleted);
    },
  );

  test(
    'propagates server error messages on update and delete failures',
    () async {
      bloc.add(const FinancePaymentDetailInitializedEvent());
      await Future<void>.delayed(Duration.zero);

      repo.serverErrorOnUpdate = 'Regra de negócio rejeitada pelo servidor.';
      bloc.add(const FinancePaymentDetailUpdatedEvent(_initialPayment));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.status, FinancePaymentDetailStatus.loaded);
      expect(bloc.state.error, FinanceUiError.updateFailed);
      expect(
        bloc.state.errorMessage,
        'Regra de negócio rejeitada pelo servidor.',
      );

      bloc.add(const FinancePaymentDetailFeedbackClearedEvent());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.error, isNull);
      expect(bloc.state.errorMessage, isNull);

      repo.serverErrorOnDelete = 'Não é possível excluir pagamento conciliado.';
      bloc.add(const FinancePaymentDetailDeletedEvent());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.status, FinancePaymentDetailStatus.loaded);
      expect(bloc.state.error, FinanceUiError.deleteFailed);
      expect(
        bloc.state.errorMessage,
        'Não é possível excluir pagamento conciliado.',
      );
    },
  );

  test('propagates stream errors with FinanceUiError mapping', () async {
    bloc.add(const FinancePaymentDetailInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    repo.paymentController.addError(
      const FinanceException(
        FinanceErrorType.unauthenticated,
        message: 'Sessão expirada.',
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, FinancePaymentDetailStatus.error);
    expect(bloc.state.error, FinanceUiError.unauthenticated);
    expect(bloc.state.errorMessage, 'Sessão expirada.');
  });
}
