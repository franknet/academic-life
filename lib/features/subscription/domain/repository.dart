import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';

/// Abstraction for subscription product catalog, in-app purchase operations,
/// and purchase persistence. Implemented by both the real `in_app_purchase`
/// repository and the mock repository.
abstract class SubscriptionRepository {
  Future<bool> isStoreAvailable();

  Future<List<SubscriptionProductEntity>> getProducts();

  Stream<SubscriptionPurchaseEntity> get purchaseStream;

  Future<void> purchaseSubscription(SubscriptionProductEntity product);

  Future<void> restorePurchases();

  Future<void> completePurchase(SubscriptionPurchaseEntity purchase);

  Future<void> savePurchase(SubscriptionPurchaseEntity purchase);

  Stream<SubscriptionPurchaseEntity?> watchActiveSubscription();

  Future<SubscriptionPurchaseEntity?> getLatestSubscription();

  void dispose();
}
