import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum FinancePaymentDetailStatus {
  initial,
  loading,
  loaded,
  submitting,
  deleted,
  error,
}

@immutable
class FinancePaymentDetailState extends Equatable {
  final FinancePaymentDetailStatus status;
  final PaymentEntity payment;
  final FinanceUiError? error;
  final String? errorMessage;
  final FinanceUiFeedback? feedback;

  const FinancePaymentDetailState({
    this.status = FinancePaymentDetailStatus.initial,
    required this.payment,
    this.error,
    this.errorMessage,
    this.feedback,
  });

  FinancePaymentDetailState copyWith({
    FinancePaymentDetailStatus? status,
    PaymentEntity? payment,
    FinanceUiError? error,
    String? errorMessage,
    bool clearError = false,
    FinanceUiFeedback? feedback,
    bool clearFeedback = false,
  }) {
    return FinancePaymentDetailState(
      status: status ?? this.status,
      payment: payment ?? this.payment,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }

  @override
  List<Object?> get props => [status, payment, error, errorMessage, feedback];
}
