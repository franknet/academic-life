import 'dart:async';

import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/subscription/data/datasources/subscription_database.dart';
import 'package:academic_life/features/subscription/data/models/subscription_purchase_model.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class SubscriptionMockRepositoryImpl implements SubscriptionRepository {
  final SubscriptionDatabase? subscriptionDatabase;
  final AuthFirebaseDataSource? authDataSource;
  final Duration simulatedDelay;
  final List<SubscriptionProductEntity> _products;

  final StreamController<SubscriptionPurchaseEntity> _purchaseController =
      StreamController<SubscriptionPurchaseEntity>.broadcast();
  final StreamController<SubscriptionPurchaseEntity?> _activeController =
      StreamController<SubscriptionPurchaseEntity?>.broadcast();

  final Set<String> _completedPurchaseIds = {};
  SubscriptionPurchaseEntity? _lastSavedPurchase;
  bool _isDisposed = false;

  SubscriptionMockRepositoryImpl({
    this.subscriptionDatabase,
    this.authDataSource,
    this.simulatedDelay = const Duration(milliseconds: 600),
    List<SubscriptionProductEntity>? initialProducts,
  }) : _products = initialProducts ?? defaultMockProducts;

  static const List<SubscriptionProductEntity> defaultMockProducts = [
    SubscriptionProductEntity(
      id: SubscriptionProductIds.monthly,
      title: 'Premium Mensal',
      description: 'Assinatura mensal do Academic Life Premium.',
      formattedPrice: 'R\$ 19,90',
      rawPrice: 19.90,
      currencyCode: 'BRL',
      billingCycle: SubscriptionBillingCycle.monthly,
    ),
    SubscriptionProductEntity(
      id: SubscriptionProductIds.annual,
      title: 'Premium Anual',
      description: 'Assinatura anual do Academic Life Premium com 20% de economia.',
      formattedPrice: 'R\$ 189,90',
      rawPrice: 189.90,
      currencyCode: 'BRL',
      billingCycle: SubscriptionBillingCycle.annual,
      discountPercentage: 20,
    ),
  ];

  Set<String> get completedPurchaseIds =>
      Set.unmodifiable(_completedPurchaseIds);

  @override
  Future<bool> isStoreAvailable() async => true;

  @override
  Future<List<SubscriptionProductEntity>> getProducts() async {
    return List.unmodifiable(_products);
  }

  @override
  Stream<SubscriptionPurchaseEntity> get purchaseStream =>
      _purchaseController.stream;

  @override
  Future<void> purchaseSubscription(SubscriptionProductEntity product) async {
    final now = DateTime.now().toUtc();
    final purchaseId = 'mock_${product.id}_${now.millisecondsSinceEpoch}';
    final uid = _resolveUserId();

    final pendingPurchase = SubscriptionPurchaseEntity(
      purchaseId: purchaseId,
      productId: product.id,
      userId: uid,
      status: SubscriptionPurchaseStatus.pending,
      platform: 'mock',
      verificationDataSource: 'mock_store',
      transactionDate: now,
      updatedAt: now,
      pendingCompletePurchase: false,
    );

    if (!_isDisposed) {
      _purchaseController.add(pendingPurchase);
    }

    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    if (_isDisposed) return;

    final completedTime = DateTime.now().toUtc();
    final purchased = pendingPurchase.copyWith(
      status: SubscriptionPurchaseStatus.purchased,
      updatedAt: completedTime,
      pendingCompletePurchase: true,
    );

    _purchaseController.add(purchased);
  }

  @override
  Future<void> restorePurchases() async {
    final existing = await getLatestSubscription();
    if (existing == null || _isDisposed) return;

    final restored = existing.copyWith(
      status: SubscriptionPurchaseStatus.restored,
      updatedAt: DateTime.now().toUtc(),
      pendingCompletePurchase: false,
    );

    _purchaseController.add(restored);
  }

  @override
  Future<void> completePurchase(SubscriptionPurchaseEntity purchase) async {
    final id = purchase.purchaseId;
    if (id != null && id.isNotEmpty) {
      _completedPurchaseIds.add(id);
    }
  }

  @override
  Future<void> savePurchase(SubscriptionPurchaseEntity purchase) async {
    final uid = _resolveUserId();
    final normalized = purchase.userId.isEmpty
        ? purchase.copyWith(userId: uid)
        : purchase;
    _lastSavedPurchase = normalized;

    final db = subscriptionDatabase;
    final currentUser = authDataSource?.currentUser;
    if (db != null && currentUser != null && currentUser.id.isNotEmpty) {
      await db.savePurchase(
        SubscriptionPurchaseModel.fromEntity(normalized),
        uid: currentUser.id,
      );
    }

    if (!_isDisposed) {
      _activeController.add(normalized);
    }
  }

  @override
  Stream<SubscriptionPurchaseEntity?> watchActiveSubscription() {
    final db = subscriptionDatabase;
    final currentUser = authDataSource?.currentUser;
    if (db != null && currentUser != null && currentUser.id.isNotEmpty) {
      return db.watchLatestPurchase(uid: currentUser.id).map(
        (model) => model?.toEntity(),
      );
    }
    return _activeController.stream;
  }

  @override
  Future<SubscriptionPurchaseEntity?> getLatestSubscription() async {
    final db = subscriptionDatabase;
    final currentUser = authDataSource?.currentUser;
    if (db != null && currentUser != null && currentUser.id.isNotEmpty) {
      final model = await db.getLatestPurchase(uid: currentUser.id);
      if (model != null) return model.toEntity();
    }
    return _lastSavedPurchase;
  }

  String _resolveUserId() {
    final uid = authDataSource?.currentUser?.id;
    if (uid != null && uid.isNotEmpty) return uid;
    return 'mock-user';
  }

  @override
  void dispose() {
    if (_isDisposed) return;
    _isDisposed = true;
    _purchaseController.close();
    _activeController.close();
  }
}
