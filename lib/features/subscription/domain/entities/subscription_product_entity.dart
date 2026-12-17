import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:equatable/equatable.dart';

class SubscriptionProductEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String formattedPrice;
  final double rawPrice;
  final String currencyCode;
  final SubscriptionBillingCycle billingCycle;
  final int? discountPercentage;

  const SubscriptionProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.formattedPrice,
    required this.rawPrice,
    required this.currencyCode,
    required this.billingCycle,
    this.discountPercentage,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    formattedPrice,
    rawPrice,
    currencyCode,
    billingCycle,
    discountPercentage,
  ];
}
