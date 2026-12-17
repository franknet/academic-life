import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/presentation/l10n/subscription_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum SubscriptionPageStatus {
  initial,
  loading,
  loaded,
  purchasing,
  restoring,
  pending,
  purchased,
  error,
}

@immutable
class SubscriptionState extends Equatable {
  final SubscriptionPageStatus status;
  final SubscriptionBillingCycle selectedBillingCycle;
  final List<SubscriptionProductEntity> products;
  final SubscriptionPurchaseEntity? activeSubscription;
  final bool isStoreAvailable;
  final SubscriptionUiError? error;
  final SubscriptionUiFeedback? feedback;

  const SubscriptionState({
    this.status = SubscriptionPageStatus.initial,
    this.selectedBillingCycle = SubscriptionBillingCycle.annual,
    this.products = const [],
    this.activeSubscription,
    this.isStoreAvailable = true,
    this.error,
    this.feedback,
  });

  SubscriptionProductEntity? get monthlyProduct =>
      _productForCycle(SubscriptionBillingCycle.monthly);

  SubscriptionProductEntity? get annualProduct =>
      _productForCycle(SubscriptionBillingCycle.annual);

  SubscriptionProductEntity? get selectedProduct =>
      _productForCycle(selectedBillingCycle) ??
      (products.isNotEmpty ? products.first : null);

  bool get isPremiumActive => activeSubscription?.isActive ?? false;

  bool get isPurchasePending => activeSubscription?.isPending ?? false;

  bool get isProcessing =>
      status == SubscriptionPageStatus.purchasing ||
      status == SubscriptionPageStatus.restoring;

  SubscriptionProductEntity? _productForCycle(SubscriptionBillingCycle cycle) {
    for (final product in products) {
      if (product.billingCycle == cycle) return product;
    }
    return null;
  }

  SubscriptionState copyWith({
    SubscriptionPageStatus? status,
    SubscriptionBillingCycle? selectedBillingCycle,
    List<SubscriptionProductEntity>? products,
    SubscriptionPurchaseEntity? activeSubscription,
    bool clearActiveSubscription = false,
    bool? isStoreAvailable,
    SubscriptionUiError? error,
    bool clearError = false,
    SubscriptionUiFeedback? feedback,
    bool clearFeedback = false,
  }) {
    return SubscriptionState(
      status: status ?? this.status,
      selectedBillingCycle: selectedBillingCycle ?? this.selectedBillingCycle,
      products: products ?? this.products,
      activeSubscription: clearActiveSubscription
          ? null
          : (activeSubscription ?? this.activeSubscription),
      isStoreAvailable: isStoreAvailable ?? this.isStoreAvailable,
      error: clearError ? null : (error ?? this.error),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }

  @override
  List<Object?> get props => [
    status,
    selectedBillingCycle,
    products,
    activeSubscription,
    isStoreAvailable,
    error,
    feedback,
  ];
}
