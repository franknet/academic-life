import 'dart:async';

import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/usecases/add_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/delete_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/update_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_finance_summary_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_event.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_state.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinanceBloc extends Bloc<FinanceEvent, FinanceState> {
  final WatchPaymentsUseCase watchPaymentsUseCase;
  final WatchFinanceSummaryUseCase watchFinanceSummaryUseCase;
  final AddPaymentUseCase addPaymentUseCase;
  final UpdatePaymentUseCase updatePaymentUseCase;
  final DeletePaymentUseCase deletePaymentUseCase;

  StreamSubscription<List<PaymentEntity>>? _paymentsSub;
  StreamSubscription<FinanceSummaryEntity?>? _summarySub;

  FinanceBloc({
    required this.watchPaymentsUseCase,
    required this.watchFinanceSummaryUseCase,
    required this.addPaymentUseCase,
    required this.updatePaymentUseCase,
    required this.deletePaymentUseCase,
  }) : super(const FinanceState()) {
    on<FinanceInitializedEvent>(_onInitialized);
    on<FinancePaymentsUpdatedEvent>(_onPaymentsUpdated);
    on<FinanceSummaryUpdatedEvent>(_onSummaryUpdated);
    on<FinanceStreamErrorEvent>(_onStreamError);
    on<FinanceSearchChangedEvent>(_onSearchChanged);
    on<FinanceFilterChangedEvent>(_onFilterChanged);
    on<FinancePaymentAddedEvent>(_onPaymentAdded);
    on<FinancePaymentUpdatedEvent>(_onPaymentUpdated);
    on<FinancePaymentDeletedEvent>(_onPaymentDeleted);
    on<FinanceFeedbackClearedEvent>(_onFeedbackCleared);
  }

  Future<void> _onInitialized(
    FinanceInitializedEvent event,
    Emitter<FinanceState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FinancePageStatus.loading,
        clearError: true,
        clearFeedback: true,
      ),
    );

    await _paymentsSub?.cancel();
    await _summarySub?.cancel();

    _paymentsSub = watchPaymentsUseCase().listen(
      (payments) => add(FinancePaymentsUpdatedEvent(payments)),
      onError: (Object error) {
        if (error is FinanceException) {
          add(
            FinanceStreamErrorEvent(
              FinanceUiError.fromException(error.type),
              message: error.message,
            ),
          );
        } else {
          add(
            FinanceStreamErrorEvent(
              FinanceUiError.loadFailed,
              message: error.toString(),
            ),
          );
        }
      },
    );

    _summarySub = watchFinanceSummaryUseCase().listen(
      (summary) => add(FinanceSummaryUpdatedEvent(summary)),
      onError: (_) {},
    );
  }

  void _onPaymentsUpdated(
    FinancePaymentsUpdatedEvent event,
    Emitter<FinanceState> emit,
  ) {
    final filtered = _applyViewFilter(
      event.payments,
      state.activeFilter,
      state.searchQuery,
    );
    emit(
      state.copyWith(
        status: state.status == FinancePageStatus.submitting
            ? FinancePageStatus.submitting
            : FinancePageStatus.loaded,
        payments: event.payments,
        filteredPayments: filtered,
        clearError: true,
      ),
    );
  }

  void _onSummaryUpdated(
    FinanceSummaryUpdatedEvent event,
    Emitter<FinanceState> emit,
  ) {
    if (event.summary == null) {
      emit(state.copyWith(clearSummary: true));
      return;
    }
    emit(state.copyWith(summary: event.summary));
  }

  void _onStreamError(
    FinanceStreamErrorEvent event,
    Emitter<FinanceState> emit,
  ) {
    emit(
      state.copyWith(
        status: FinancePageStatus.error,
        error: event.error,
        errorMessage: event.message,
      ),
    );
  }

  void _onSearchChanged(
    FinanceSearchChangedEvent event,
    Emitter<FinanceState> emit,
  ) {
    final filtered = _applyViewFilter(
      state.payments,
      state.activeFilter,
      event.query,
    );
    emit(
      state.copyWith(
        searchQuery: event.query,
        filteredPayments: filtered,
      ),
    );
  }

  void _onFilterChanged(
    FinanceFilterChangedEvent event,
    Emitter<FinanceState> emit,
  ) {
    final filtered = _applyViewFilter(
      state.payments,
      event.filter,
      state.searchQuery,
    );
    emit(
      state.copyWith(
        activeFilter: event.filter,
        filteredPayments: filtered,
      ),
    );
  }

  Future<void> _onPaymentAdded(
    FinancePaymentAddedEvent event,
    Emitter<FinanceState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FinancePageStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await addPaymentUseCase(event.payment);
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          feedback: FinanceUiFeedback.added,
        ),
      );
    } on FinanceException catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.saveFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onPaymentUpdated(
    FinancePaymentUpdatedEvent event,
    Emitter<FinanceState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FinancePageStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await updatePaymentUseCase(event.payment);
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          feedback: FinanceUiFeedback.updated,
        ),
      );
    } on FinanceException catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.updateFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onPaymentDeleted(
    FinancePaymentDeletedEvent event,
    Emitter<FinanceState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FinancePageStatus.submitting,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await deletePaymentUseCase(event.id);
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          feedback: FinanceUiFeedback.deleted,
        ),
      );
    } on FinanceException catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FinancePageStatus.loaded,
          error: FinanceUiError.deleteFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onFeedbackCleared(
    FinanceFeedbackClearedEvent event,
    Emitter<FinanceState> emit,
  ) {
    emit(state.copyWith(clearError: true, clearFeedback: true));
  }

  List<PaymentEntity> _applyViewFilter(
    List<PaymentEntity> payments,
    String filter,
    String query,
  ) {
    final normalizedQuery = query.toLowerCase().trim();
    return payments.where((payment) {
      final matchesFilter =
          filter == 'all' || payment.status == filter || payment.type == filter;
      if (!matchesFilter) return false;
      if (normalizedQuery.isEmpty) return true;

      final searchable = [
        payment.seq ?? '',
        payment.installment ?? '',
        payment.type,
        payment.typeLabel ?? '',
        payment.paymentPlan ?? '',
        payment.formattedDueDate ?? payment.dueDate,
        payment.formattedDocumentValue ?? payment.documentValue,
        payment.formattedPaidDate ?? payment.paidDate ?? '',
        payment.statusLabel ?? payment.status,
      ].join(' ').toLowerCase();

      return searchable.contains(normalizedQuery);
    }).toList();
  }

  @override
  Future<void> close() async {
    await _paymentsSub?.cancel();
    await _summarySub?.cancel();
    return super.close();
  }
}
