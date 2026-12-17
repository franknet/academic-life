import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/subscription/data/datasources/subscription_database.dart';
import 'package:academic_life/features/subscription/data/datasources/subscription_iap_data_source.dart';
import 'package:academic_life/features/subscription/data/models/subscription_purchase_model.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionIapDataSource iapDataSource;
  final SubscriptionDatabase subscriptionDatabase;
  final AuthFirebaseDataSource authDataSource;

  SubscriptionRepositoryImpl({
    required this.iapDataSource,
    required this.subscriptionDatabase,
    required this.authDataSource,
  });

  @override
  Future<bool> isStoreAvailable() => iapDataSource.isAvailable();

  @override
  Future<List<SubscriptionProductEntity>> getProducts() async {
    final models = await iapDataSource.queryProducts(
      SubscriptionProductIds.all,
    );
    final entities = models.map((model) => model.toEntity()).toList();
    entities.sort((a, b) {
      if (a.billingCycle == b.billingCycle) return 0;
      return a.billingCycle == SubscriptionBillingCycle.monthly ? -1 : 1;
    });
    return entities;
  }

  @override
  Stream<SubscriptionPurchaseEntity> get purchaseStream {
    return iapDataSource.rawPurchaseStream.map((details) {
      final uid = authDataSource.currentUser?.id ?? '';
      return SubscriptionPurchaseModel.fromPurchaseDetails(
        details,
        userId: uid,
        platform: iapDataSource.currentPlatform,
      ).toEntity();
    });
  }

  @override
  Future<void> purchaseSubscription(SubscriptionProductEntity product) async {
    final uid = authDataSource.currentUser?.id ?? '';
    if (uid.isEmpty) {
      throw const SubscriptionException(SubscriptionErrorType.unauthenticated);
    }
    await iapDataSource.buySubscription(product.id, applicationUserName: uid);
  }

  @override
  Future<void> restorePurchases() async {
    await iapDataSource.restorePurchases(
      applicationUserName: authDataSource.currentUser?.id,
    );
  }

  @override
  Future<void> completePurchase(SubscriptionPurchaseEntity purchase) async {
    await iapDataSource.completePurchase(purchase);
  }

  @override
  Future<void> savePurchase(SubscriptionPurchaseEntity purchase) async {
    await subscriptionDatabase.savePurchase(
      SubscriptionPurchaseModel.fromEntity(purchase),
      uid: purchase.userId.isNotEmpty ? purchase.userId : null,
    );
  }

  @override
  Stream<SubscriptionPurchaseEntity?> watchActiveSubscription() {
    return subscriptionDatabase.watchLatestPurchase().map(
      (model) => model?.toEntity(),
    );
  }

  @override
  Future<SubscriptionPurchaseEntity?> getLatestSubscription() async {
    final model = await subscriptionDatabase.getLatestPurchase();
    return model?.toEntity();
  }

  @override
  void dispose() {}
}
