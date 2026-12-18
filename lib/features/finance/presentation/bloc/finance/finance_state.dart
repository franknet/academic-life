import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum FinancePageStatus { initial, loading, loaded, submitting, error }

@immutable
class FinanceState extends Equatable {
  final FinancePageStatus status;
  final List<PaymentEntity> payments;
  final List<PaymentEntity> filteredPayments;
  final FinanceSummaryEntity? summary;
  final String activeFilter;
  final String searchQuery;
  final FinanceUiError? error;
  final String? errorMessage;
  final FinanceUiFeedback? feedback;

  const FinanceState({
    this.status = FinancePageStatus.initial,
    this.payments = const [],
    this.filteredPayments = const [],
    this.summary,
    this.activeFilter = 'all',
    this.searchQuery = '',
    this.error,
    this.errorMessage,
    this.feedback,
  });

  FinanceState copyWith({
    FinancePageStatus? status,
    List<PaymentEntity>? payments,
    List<PaymentEntity>? filteredPayments,
    FinanceSummaryEntity? summary,
    bool clearSummary = false,
    String? activeFilter,
    String? searchQuery,
    FinanceUiError? error,
    String? errorMessage,
    bool clearError = false,
    FinanceUiFeedback? feedback,
    bool clearFeedback = false,
  }) {
    return FinanceState(
      status: status ?? this.status,
      payments: payments ?? this.payments,
      filteredPayments: filteredPayments ?? this.filteredPayments,
      summary: clearSummary ? null : (summary ?? this.summary),
      activeFilter: activeFilter ?? this.activeFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }

  @override
  List<Object?> get props => [
    status,
    payments,
    filteredPayments,
    summary,
    activeFilter,
    searchQuery,
    error,
    errorMessage,
    feedback,
  ];
}
