import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:equatable/equatable.dart';

abstract class FinancePaymentDetailEvent extends Equatable {
  const FinancePaymentDetailEvent();

  @override
  List<Object?> get props => [];
}

class FinancePaymentDetailInitializedEvent extends FinancePaymentDetailEvent {
  const FinancePaymentDetailInitializedEvent();
}

class FinancePaymentDetailDataUpdatedEvent extends FinancePaymentDetailEvent {
  final PaymentEntity? payment;

  const FinancePaymentDetailDataUpdatedEvent(this.payment);

  @override
  List<Object?> get props => [payment];
}

class FinancePaymentDetailStreamErrorEvent extends FinancePaymentDetailEvent {
  final FinanceUiError error;
  final String? message;

  const FinancePaymentDetailStreamErrorEvent(this.error, {this.message});

  @override
  List<Object?> get props => [error, message];
}

class FinancePaymentDetailUpdatedEvent extends FinancePaymentDetailEvent {
  final PaymentEntity payment;

  const FinancePaymentDetailUpdatedEvent(this.payment);

  @override
  List<Object?> get props => [payment];
}

class FinancePaymentDetailDeletedEvent extends FinancePaymentDetailEvent {
  const FinancePaymentDetailDeletedEvent();
}

class FinancePaymentDetailFeedbackClearedEvent
    extends FinancePaymentDetailEvent {
  const FinancePaymentDetailFeedbackClearedEvent();
}
