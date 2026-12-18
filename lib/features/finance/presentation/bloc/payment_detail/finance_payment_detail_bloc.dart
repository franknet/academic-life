import 'dart:async';

import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/usecases/delete_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/update_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payment_use_case.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_event.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_state.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinancePaymentDetailBloc
    extends Bloc<FinancePaymentDetailEvent, FinancePaymentDetailState> {
  final WatchPaymentUseCase watchPaymentUseCase;
  final UpdatePaymentUseCase updatePaymentUseCase;
  final DeletePaymentUseCase deletePaymentUseCase;

  StreamSubscription<PaymentEntity?>? _paymentSub;

  FinancePaymentDetailBloc({
    required PaymentEntity initialPayment,
    required this.watchPaymentUseCase,
    required this.updatePaymentUseCase,
    required this.deletePaymentUseCase,
  }) : super(FinancePaymentDetailState(payment: initialPayment)) {
    on<FinancePaymentDetailInitializedEvent>(_onInitialized);
    on<FinancePaymentDetailDataUpdatedEvent>(_onDataUpdated);
    on<FinancePaymentDetailStreamErrorEvent>(_onStreamError);
    on<FinancePaymentDetailUpdatedEvent>(_onPaymentUpdated);
    on<FinancePaymentDetailDeletedEvent>(_onPaymentDeleted);
    on<FinancePaymentDetailFeedbackClearedEvent>(_onFeedbackCleared);
  }

  Future<void> _onInitialized(
    FinancePaymentDetailInitializedEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) async {
    await _paymentSub?.cancel();

    final id = state.payment.id;
    if (id == null || id.isEmpty) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          clearError: true,
          clearFeedback: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: FinancePaymentDetailStatus.loading,
        clearError: true,
        clearFeedback: true,
      ),
    );

    _paymentSub = watchPaymentUseCase(id).listen(
      (payment) => add(FinancePaymentDetailDataUpdatedEvent(payment)),
      onError: (Object error) {
        if (error is FinanceException) {
          add(
            FinancePaymentDetailStreamErrorEvent(
              FinanceUiError.fromException(error.type),
              message: error.message,
            ),
          );
        } else {
          add(
            FinancePaymentDetailStreamErrorEvent(
              FinanceUiError.loadFailed,
              message: error.toString(),
            ),
          );
        }
      },
    );
  }

  void _onDataUpdated(
    FinancePaymentDetailDataUpdatedEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) {
    final payment = event.payment;
    if (payment == null) {
      if (state.status == FinancePaymentDetailStatus.submitting ||
          state.status == FinancePaymentDetailStatus.deleted) {
        emit(state.copyWith(status: state.status));
        return;
      }
      emit(state.copyWith(status: FinancePaymentDetailStatus.deleted));
      return;
    }

    emit(
      state.copyWith(
        status: state.status == FinancePaymentDetailStatus.submitting
            ? FinancePaymentDetailStatus.submitting
            : FinancePaymentDetailStatus.loaded,
        payment: payment,
        clearError: true,
      ),
    );
  }

  void _onStreamError(
    FinancePaymentDetailStreamErrorEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) {
    emit(
      state.copyWith(
        status: FinancePaymentDetailStatus.error,
        error: event.error,
        errorMessage: event.message,
      ),
    );
  }

  Future<void> _onPaymentUpdated(
    FinancePaymentDetailUpdatedEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FinancePaymentDetailStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await updatePaymentUseCase(event.payment);
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          feedback: FinanceUiFeedback.updated,
        ),
      );
    } on FinanceException catch (e) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          error: FinanceUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          error: FinanceUiError.updateFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onPaymentDeleted(
    FinancePaymentDetailDeletedEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) async {
    final id = state.payment.id;
    if (id == null || id.isEmpty) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          error: FinanceUiError.deleteFailed,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: FinancePaymentDetailStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await deletePaymentUseCase(id);
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.deleted,
          feedback: FinanceUiFeedback.deleted,
        ),
      );
    } on FinanceException catch (e) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          error: FinanceUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FinancePaymentDetailStatus.loaded,
          error: FinanceUiError.deleteFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onFeedbackCleared(
    FinancePaymentDetailFeedbackClearedEvent event,
    Emitter<FinancePaymentDetailState> emit,
  ) {
    emit(state.copyWith(clearError: true, clearFeedback: true));
  }

  @override
  Future<void> close() async {
    await _paymentSub?.cancel();
    return super.close();
  }
}
