import 'package:academic_life/features/subscription/data/models/subscription_product_model.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionIapDataSource {
  final InAppPurchase? _injectedIap;
  final Map<String, ProductDetails> _productDetailsById = {};
  final Map<String, PurchaseDetails> _rawPurchasesByKey = {};

  SubscriptionIapDataSource({InAppPurchase? inAppPurchase})
    : _injectedIap = inAppPurchase;

  InAppPurchase get _iap => _injectedIap ?? InAppPurchase.instance;

  String get currentPlatform {
    if (kIsWeb) return 'web';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'android',
      TargetPlatform.iOS => 'ios',
      TargetPlatform.macOS => 'macos',
      _ => 'unknown',
    };
  }

  Future<bool> isAvailable() async {
    if (kIsWeb) return false;
    try {
      return await _iap.isAvailable();
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<List<SubscriptionProductModel>> queryProducts(
    Set<String> productIds,
  ) async {
    final response = await _iap.queryProductDetails(productIds);
    if (response.error != null) {
      throw SubscriptionException(
        SubscriptionErrorType.purchaseFailed,
        message: response.error!.message,
      );
    }

    final products = <SubscriptionProductModel>[];
    for (final details in response.productDetails) {
      _productDetailsById[details.id] = details;
      products.add(SubscriptionProductModel.fromProductDetails(details));
    }

    if (products.isEmpty) {
      throw const SubscriptionException(SubscriptionErrorType.productsNotFound);
    }

    return products;
  }

  Stream<PurchaseDetails> get rawPurchaseStream {
    if (kIsWeb) return const Stream.empty();
    return _iap.purchaseStream.expand((purchases) => purchases).map((purchase) {
      _rawPurchasesByKey[_buildPurchaseKey(
        purchaseId: purchase.purchaseID,
        productId: purchase.productID,
        transactionDateMillis: purchase.transactionDate,
      )] = purchase;
      return purchase;
    });
  }

  Future<void> buySubscription(
    String productId, {
    String? applicationUserName,
  }) async {
    var details = _productDetailsById[productId];
    if (details == null) {
      await queryProducts({productId});
      details = _productDetailsById[productId];
    }

    if (details == null) {
      throw const SubscriptionException(SubscriptionErrorType.productsNotFound);
    }

    final started = await _iap.buyNonConsumable(
      purchaseParam: PurchaseParam(
        productDetails: details,
        applicationUserName: applicationUserName,
      ),
    );

    if (!started) {
      throw const SubscriptionException(SubscriptionErrorType.purchaseFailed);
    }
  }

  Future<void> restorePurchases({String? applicationUserName}) async {
    try {
      await _iap.restorePurchases(applicationUserName: applicationUserName);
    } catch (e) {
      throw SubscriptionException(
        SubscriptionErrorType.restoreFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> completePurchase(SubscriptionPurchaseEntity purchase) async {
    final key = _buildPurchaseKey(
      purchaseId: purchase.purchaseId,
      productId: purchase.productId,
      transactionDateMillis: purchase.transactionDate?.millisecondsSinceEpoch
          .toString(),
    );
    final raw =
        _rawPurchasesByKey[key] ??
        (purchase.purchaseId != null
            ? _rawPurchasesByKey[purchase.purchaseId]
            : null);

    if (raw != null && raw.pendingCompletePurchase) {
      await _iap.completePurchase(raw);
    }
  }

  String _buildPurchaseKey({
    String? purchaseId,
    required String productId,
    String? transactionDateMillis,
  }) {
    if (purchaseId != null && purchaseId.isNotEmpty) {
      return purchaseId;
    }
    return '${productId}_${transactionDateMillis ?? ''}';
  }
}
