import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:equatable/equatable.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class SubscriptionInitializedEvent extends SubscriptionEvent {
  const SubscriptionInitializedEvent();
}

class SubscriptionBillingCycleChangedEvent extends SubscriptionEvent {
  final SubscriptionBillingCycle billingCycle;

  const SubscriptionBillingCycleChangedEvent(this.billingCycle);

  @override
  List<Object?> get props => [billingCycle];
}

class SubscriptionPurchaseRequestedEvent extends SubscriptionEvent {
  const SubscriptionPurchaseRequestedEvent();
}

class SubscriptionRestoreRequestedEvent extends SubscriptionEvent {
  const SubscriptionRestoreRequestedEvent();
}

class SubscriptionPurchaseUpdatedEvent extends SubscriptionEvent {
  final SubscriptionPurchaseEntity purchase;

  const SubscriptionPurchaseUpdatedEvent(this.purchase);

  @override
  List<Object?> get props => [purchase];
}

class SubscriptionActivePurchaseChangedEvent extends SubscriptionEvent {
  final SubscriptionPurchaseEntity? purchase;

  const SubscriptionActivePurchaseChangedEvent(this.purchase);

  @override
  List<Object?> get props => [purchase];
}

class SubscriptionFeedbackClearedEvent extends SubscriptionEvent {
  const SubscriptionFeedbackClearedEvent();
}
