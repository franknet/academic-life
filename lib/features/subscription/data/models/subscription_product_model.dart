import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionProductModel {
  final String id;
  final String title;
  final String description;
  final String formattedPrice;
  final double rawPrice;
  final String currencyCode;
  final SubscriptionBillingCycle billingCycle;
  final int? discountPercentage;

  const SubscriptionProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.formattedPrice,
    required this.rawPrice,
    required this.currencyCode,
    required this.billingCycle,
    this.discountPercentage,
  });

  factory SubscriptionProductModel.fromJson(Map<String, dynamic> json) {
    final cycleName = json['billingCycle'] as String?;
    final cycle = cycleName == SubscriptionBillingCycle.annual.name
        ? SubscriptionBillingCycle.annual
        : SubscriptionBillingCycle.monthly;

    return SubscriptionProductModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      formattedPrice: json['formattedPrice'] as String? ?? '',
      rawPrice: (json['rawPrice'] as num?)?.toDouble() ?? 0.0,
      currencyCode: json['currencyCode'] as String? ?? 'BRL',
      billingCycle: cycle,
      discountPercentage: json['discountPercentage'] as int?,
    );
  }

  factory SubscriptionProductModel.fromProductDetails(ProductDetails details) {
    final isAnnual = details.id == SubscriptionProductIds.annual;
    return SubscriptionProductModel(
      id: details.id,
      title: details.title,
      description: details.description,
      formattedPrice: details.price,
      rawPrice: details.rawPrice,
      currencyCode: details.currencyCode,
      billingCycle: isAnnual
          ? SubscriptionBillingCycle.annual
          : SubscriptionBillingCycle.monthly,
      discountPercentage: isAnnual ? 20 : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'formattedPrice': formattedPrice,
      'rawPrice': rawPrice,
      'currencyCode': currencyCode,
      'billingCycle': billingCycle.name,
      if (discountPercentage != null) 'discountPercentage': discountPercentage,
    };
  }

  SubscriptionProductEntity toEntity() {
    return SubscriptionProductEntity(
      id: id,
      title: title,
      description: description,
      formattedPrice: formattedPrice,
      rawPrice: rawPrice,
      currencyCode: currencyCode,
      billingCycle: billingCycle,
      discountPercentage: discountPercentage,
    );
  }
}
