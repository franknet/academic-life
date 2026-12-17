import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionPurchaseModel {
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

  const SubscriptionPurchaseModel({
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

  factory SubscriptionPurchaseModel.fromJson(Map<String, dynamic> json) {
    final statusName = json['status'] as String?;
    final parsedStatus = SubscriptionPurchaseStatus.values.firstWhere(
      (value) => value.name == statusName,
      orElse: () => SubscriptionPurchaseStatus.pending,
    );

    return SubscriptionPurchaseModel(
      purchaseId: json['purchaseId'] as String?,
      productId: json['productId'] as String? ?? '',
      userId: (json['uid'] as String?) ?? (json['userId'] as String?) ?? '',
      status: parsedStatus,
      platform: json['platform'] as String? ?? 'unknown',
      verificationDataSource: json['verificationDataSource'] as String?,
      serverVerificationData: json['serverVerificationData'] as String?,
      localVerificationData: json['localVerificationData'] as String?,
      transactionDate: _parseDateTime(json['transactionDate']),
      updatedAt:
          _parseDateTime(json['updatedAt']) ?? DateTime.now().toUtc(),
      pendingCompletePurchase:
          json['pendingCompletePurchase'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
    );
  }

  factory SubscriptionPurchaseModel.fromEntity(
    SubscriptionPurchaseEntity entity,
  ) {
    return SubscriptionPurchaseModel(
      purchaseId: entity.purchaseId,
      productId: entity.productId,
      userId: entity.userId,
      status: entity.status,
      platform: entity.platform,
      verificationDataSource: entity.verificationDataSource,
      serverVerificationData: entity.serverVerificationData,
      localVerificationData: entity.localVerificationData,
      transactionDate: entity.transactionDate,
      updatedAt: entity.updatedAt,
      pendingCompletePurchase: entity.pendingCompletePurchase,
      errorMessage: entity.errorMessage,
    );
  }

  factory SubscriptionPurchaseModel.fromPurchaseDetails(
    PurchaseDetails details, {
    required String userId,
    required String platform,
  }) {
    final status = switch (details.status) {
      PurchaseStatus.pending => SubscriptionPurchaseStatus.pending,
      PurchaseStatus.purchased => SubscriptionPurchaseStatus.purchased,
      PurchaseStatus.restored => SubscriptionPurchaseStatus.restored,
      PurchaseStatus.canceled => SubscriptionPurchaseStatus.canceled,
      PurchaseStatus.error => SubscriptionPurchaseStatus.error,
    };

    final rawTransactionMillis = int.tryParse(details.transactionDate ?? '');
    final transactionDate = rawTransactionMillis != null
        ? DateTime.fromMillisecondsSinceEpoch(
            rawTransactionMillis,
            isUtc: true,
          )
        : null;

    return SubscriptionPurchaseModel(
      purchaseId: details.purchaseID,
      productId: details.productID,
      userId: userId,
      status: status,
      platform: platform,
      verificationDataSource: details.verificationData.source,
      serverVerificationData:
          details.verificationData.serverVerificationData,
      localVerificationData: details.verificationData.localVerificationData,
      transactionDate: transactionDate,
      updatedAt: DateTime.now().toUtc(),
      pendingCompletePurchase: details.pendingCompletePurchase,
      errorMessage: details.error?.message,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': userId,
      if (purchaseId != null) 'purchaseId': purchaseId,
      'productId': productId,
      'status': status.name,
      'platform': platform,
      if (verificationDataSource != null)
        'verificationDataSource': verificationDataSource,
      if (serverVerificationData != null)
        'serverVerificationData': serverVerificationData,
      if (localVerificationData != null)
        'localVerificationData': localVerificationData,
      if (transactionDate != null)
        'transactionDate': transactionDate!.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
      'pendingCompletePurchase': pendingCompletePurchase,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  SubscriptionPurchaseEntity toEntity() {
    return SubscriptionPurchaseEntity(
      purchaseId: purchaseId,
      productId: productId,
      userId: userId,
      status: status,
      platform: platform,
      verificationDataSource: verificationDataSource,
      serverVerificationData: serverVerificationData,
      localVerificationData: localVerificationData,
      transactionDate: transactionDate,
      updatedAt: updatedAt,
      pendingCompletePurchase: pendingCompletePurchase,
      errorMessage: errorMessage,
    );
  }

  SubscriptionPurchaseModel copyWith({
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
    return SubscriptionPurchaseModel(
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

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value.toUtc();
    if (value is Timestamp) return value.toDate().toUtc();
    if (value is String) return DateTime.tryParse(value)?.toUtc();
    return null;
  }
}
