import 'package:equatable/equatable.dart';

enum SubscriptionPurchaseStatus { pending, purchased, restored, canceled, error }

class SubscriptionPurchaseEntity extends Equatable {
  final String? purchaseId;
  final String productId;
  final String userId;
  final SubscriptionPurchaseStatus status;
  final String platform;
  final String? verificationDataSource;
  final String? serverVerificationData;
  final String? localVerificationData;
  final DateTime? transactionDate;
  final DateTime updatedAt;
  final bool pendingCompletePurchase;
  final String? errorMessage;

  const SubscriptionPurchaseEntity({
    this.purchaseId,
    required this.productId,
    required this.userId,
    required this.status,
    required this.platform,
    this.verificationDataSource,
    this.serverVerificationData,
    this.localVerificationData,
    this.transactionDate,
    required this.updatedAt,
    this.pendingCompletePurchase = false,
    this.errorMessage,
  });

  bool get isActive =>
      status == SubscriptionPurchaseStatus.purchased ||
      status == SubscriptionPurchaseStatus.restored;

  bool get isPending => status == SubscriptionPurchaseStatus.pending;

  bool get shouldPersist => isActive || isPending;

  SubscriptionPurchaseEntity copyWith({
    String? purchaseId,
    String? productId,
    String? userId,
    SubscriptionPurchaseStatus? status,
    String? platform,
    String? verificationDataSource,
    String? serverVerificationData,
    String? localVerificationData,
    DateTime? transactionDate,
    DateTime? updatedAt,
    bool? pendingCompletePurchase,
    String? errorMessage,
  }) {
    return SubscriptionPurchaseEntity(
      purchaseId: purchaseId ?? this.purchaseId,
      productId: productId ?? this.productId,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      platform: platform ?? this.platform,
      verificationDataSource:
          verificationDataSource ?? this.verificationDataSource,
      serverVerificationData:
          serverVerificationData ?? this.serverVerificationData,
      localVerificationData:
          localVerificationData ?? this.localVerificationData,
      transactionDate: transactionDate ?? this.transactionDate,
      updatedAt: updatedAt ?? this.updatedAt,
      pendingCompletePurchase:
          pendingCompletePurchase ?? this.pendingCompletePurchase,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    purchaseId,
    productId,
    userId,
    status,
    platform,
    verificationDataSource,
    serverVerificationData,
    localVerificationData,
    transactionDate,
    updatedAt,
    pendingCompletePurchase,
    errorMessage,
  ];
}
