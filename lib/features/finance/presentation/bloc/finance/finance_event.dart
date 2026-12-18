import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:equatable/equatable.dart';

abstract class FinanceEvent extends Equatable {
  const FinanceEvent();

  @override
  List<Object?> get props => [];
}

class FinanceInitializedEvent extends FinanceEvent {
  const FinanceInitializedEvent();
}

class FinancePaymentsUpdatedEvent extends FinanceEvent {
  final List<PaymentEntity> payments;

  const FinancePaymentsUpdatedEvent(this.payments);

  @override
  List<Object?> get props => [payments];
}

class FinanceSummaryUpdatedEvent extends FinanceEvent {
  final FinanceSummaryEntity? summary;

  const FinanceSummaryUpdatedEvent(this.summary);

  @override
  List<Object?> get props => [summary];
}

class FinanceStreamErrorEvent extends FinanceEvent {
  final FinanceUiError error;
  final String? message;

  const FinanceStreamErrorEvent(this.error, {this.message});

  @override
  List<Object?> get props => [error, message];
}

class FinanceSearchChangedEvent extends FinanceEvent {
  final String query;

  const FinanceSearchChangedEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class FinanceFilterChangedEvent extends FinanceEvent {
  final String filter;

  const FinanceFilterChangedEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}

class FinancePaymentAddedEvent extends FinanceEvent {
  final PaymentEntity payment;

  const FinancePaymentAddedEvent(this.payment);

  @override
  List<Object?> get props => [payment];
}

class FinancePaymentUpdatedEvent extends FinanceEvent {
  final PaymentEntity payment;

  const FinancePaymentUpdatedEvent(this.payment);

  @override
  List<Object?> get props => [payment];
}

class FinancePaymentDeletedEvent extends FinanceEvent {
  final String id;

  const FinancePaymentDeletedEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class FinanceFeedbackClearedEvent extends FinanceEvent {
  const FinanceFeedbackClearedEvent();
}
