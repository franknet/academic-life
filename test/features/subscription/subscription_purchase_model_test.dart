import 'package:academic_life/features/subscription/data/models/subscription_purchase_model.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SubscriptionPurchaseModel', () {
    test('toJson includes uid and pending status for pending purchases', () {
      final now = DateTime.utc(2026, 12, 17, 20, 0, 0);
      final entity = SubscriptionPurchaseEntity(
        purchaseId: 'gpa.1234-5678',
        productId: SubscriptionProductIds.annual,
        userId: 'user-uid-123',
        status: SubscriptionPurchaseStatus.pending,
        platform: 'android',
        verificationDataSource: 'google_play',
        transactionDate: now,
        updatedAt: now,
        pendingCompletePurchase: false,
      );

      final model = SubscriptionPurchaseModel.fromEntity(entity);
      final json = model.toJson();

      expect(json['uid'], 'user-uid-123');
      expect(json['purchaseId'], 'gpa.1234-5678');
      expect(json['productId'], SubscriptionProductIds.annual);
      expect(json['status'], 'pending');
      expect(json['platform'], 'android');
      expect(json['pendingCompletePurchase'], isFalse);

      final roundTrip = SubscriptionPurchaseModel.fromJson(json).toEntity();
      expect(roundTrip, equals(entity));
    });

    test('fromJson parses Firestore Timestamp and uid for purchased status', () {
      final updatedAt = DateTime.utc(2026, 12, 17, 21, 30, 0);
      final json = <String, dynamic>{
        'uid': 'user-uid-456',
        'purchaseId': 'ios-tx-999',
        'productId': SubscriptionProductIds.monthly,
        'status': 'purchased',
        'platform': 'ios',
        'serverVerificationData': 'receipt-data',
        'transactionDate': Timestamp.fromDate(updatedAt),
        'updatedAt': Timestamp.fromDate(updatedAt),
        'pendingCompletePurchase': true,
      };

      final model = SubscriptionPurchaseModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity.userId, 'user-uid-456');
      expect(entity.purchaseId, 'ios-tx-999');
      expect(entity.productId, SubscriptionProductIds.monthly);
      expect(entity.status, SubscriptionPurchaseStatus.purchased);
      expect(entity.isActive, isTrue);
      expect(entity.isPending, isFalse);
      expect(entity.pendingCompletePurchase, isTrue);
      expect(entity.updatedAt, updatedAt);
    });
  });
}
