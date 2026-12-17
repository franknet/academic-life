import 'dart:async';

import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';
import 'package:academic_life/features/subscription/domain/usecases/complete_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/get_subscription_products_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/purchase_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/restore_subscriptions_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/save_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_purchase_updates_use_case.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_event.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_state.dart';
import 'package:academic_life/features/subscription/presentation/l10n/subscription_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeSubscriptionRepository implements SubscriptionRepository {
  bool storeAvailable = true;
  bool shouldThrowOnPurchase = false;
  bool shouldThrowOnSave = false;

  final List<SubscriptionProductEntity> productsToReturn = const [
    SubscriptionProductEntity(
      id: SubscriptionProductIds.monthly,
      title: 'Premium Mensal',
      description: 'Mensal',
      formattedPrice: 'R\$ 19,90',
      rawPrice: 19.90,
      currencyCode: 'BRL',
      billingCycle: SubscriptionBillingCycle.monthly,
    ),
    SubscriptionProductEntity(
      id: SubscriptionProductIds.annual,
      title: 'Premium Anual',
      description: 'Anual',
      formattedPrice: 'R\$ 189,90',
      rawPrice: 189.90,
      currencyCode: 'BRL',
      billingCycle: SubscriptionBillingCycle.annual,
      discountPercentage: 20,
    ),
  ];

  final StreamController<SubscriptionPurchaseEntity> purchaseController =
      StreamController<SubscriptionPurchaseEntity>.broadcast();
  final StreamController<SubscriptionPurchaseEntity?> activeController =
      StreamController<SubscriptionPurchaseEntity?>.broadcast();

  final List<SubscriptionPurchaseEntity> savedPurchases = [];
  final List<SubscriptionPurchaseEntity> completedPurchases = [];
  final List<SubscriptionProductEntity> requestedProducts = [];
  bool restoreCalled = false;

  @override
  Future<bool> isStoreAvailable() async => storeAvailable;

  @override
  Future<List<SubscriptionProductEntity>> getProducts() async =>
      productsToReturn;

  @override
  Stream<SubscriptionPurchaseEntity> get purchaseStream =>
      purchaseController.stream;

  @override
  Future<void> purchaseSubscription(SubscriptionProductEntity product) async {
    if (shouldThrowOnPurchase) {
      throw const SubscriptionException(SubscriptionErrorType.purchaseFailed);
    }
    requestedProducts.add(product);
  }

  @override
  Future<void> restorePurchases() async {
    restoreCalled = true;
  }

  @override
  Future<void> completePurchase(SubscriptionPurchaseEntity purchase) async {
    completedPurchases.add(purchase);
  }

  @override
  Future<void> savePurchase(SubscriptionPurchaseEntity purchase) async {
    if (shouldThrowOnSave) {
      throw const SubscriptionException(
        SubscriptionErrorType.persistenceFailed,
      );
    }
    savedPurchases.add(purchase);
    activeController.add(purchase);
  }

  @override
  Stream<SubscriptionPurchaseEntity?> watchActiveSubscription() =>
      activeController.stream;

  @override
  Future<SubscriptionPurchaseEntity?> getLatestSubscription() async =>
      savedPurchases.isEmpty ? null : savedPurchases.last;

  @override
  void dispose() {
    purchaseController.close();
    activeController.close();
  }
}

SubscriptionBloc _createBloc(_FakeSubscriptionRepository repository) {
  return SubscriptionBloc(
    getSubscriptionProductsUseCase: GetSubscriptionProductsUseCase(
      repository: repository,
    ),
    purchaseSubscriptionUseCase: PurchaseSubscriptionUseCase(
      repository: repository,
    ),
    restoreSubscriptionsUseCase: RestoreSubscriptionsUseCase(
      repository: repository,
    ),
    watchPurchaseUpdatesUseCase: WatchPurchaseUpdatesUseCase(
      repository: repository,
    ),
    completeSubscriptionPurchaseUseCase: CompleteSubscriptionPurchaseUseCase(
      repository: repository,
    ),
    saveSubscriptionPurchaseUseCase: SaveSubscriptionPurchaseUseCase(
      repository: repository,
    ),
    watchActiveSubscriptionUseCase: WatchActiveSubscriptionUseCase(
      repository: repository,
    ),
  );
}

void main() {
  group('SubscriptionBloc', () {
    late _FakeSubscriptionRepository repository;
    late SubscriptionBloc bloc;

    setUp(() {
      repository = _FakeSubscriptionRepository();
      bloc = _createBloc(repository);
    });

    tearDown(() async {
      await bloc.close();
      repository.dispose();
    });

    test('loads products on initialization and toggles billing cycle', () async {
      bloc.add(const SubscriptionInitializedEvent());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.status, SubscriptionPageStatus.loaded);
      expect(bloc.state.products.length, 2);
      expect(bloc.state.selectedBillingCycle, SubscriptionBillingCycle.annual);
      expect(bloc.state.selectedProduct?.id, SubscriptionProductIds.annual);

      bloc.add(
        const SubscriptionBillingCycleChangedEvent(
          SubscriptionBillingCycle.monthly,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(
        bloc.state.selectedBillingCycle,
        SubscriptionBillingCycle.monthly,
      );
      expect(bloc.state.selectedProduct?.id, SubscriptionProductIds.monthly);
    });

    test(
      'persists pending and purchased purchases and completes store transaction',
      () async {
        bloc.add(const SubscriptionInitializedEvent());
        await Future<void>.delayed(const Duration(milliseconds: 20));

        bloc.add(const SubscriptionPurchaseRequestedEvent());
        await Future<void>.delayed(const Duration(milliseconds: 20));

        expect(bloc.state.status, SubscriptionPageStatus.purchasing);
        expect(repository.requestedProducts.single.id, SubscriptionProductIds.annual);

        final now = DateTime.utc(2026, 12, 17, 22, 0, 0);
        final pendingPurchase = SubscriptionPurchaseEntity(
          purchaseId: 'tx-100',
          productId: SubscriptionProductIds.annual,
          userId: 'uid-abc',
          status: SubscriptionPurchaseStatus.pending,
          platform: 'android',
          transactionDate: now,
          updatedAt: now,
          pendingCompletePurchase: false,
        );

        repository.purchaseController.add(pendingPurchase);
        await Future<void>.delayed(const Duration(milliseconds: 20));

        expect(bloc.state.status, SubscriptionPageStatus.pending);
        expect(bloc.state.isPurchasePending, isTrue);
        expect(repository.savedPurchases.length, 1);
        expect(
          repository.savedPurchases.last.status,
          SubscriptionPurchaseStatus.pending,
        );
        expect(repository.completedPurchases, isEmpty);

        final purchased = pendingPurchase.copyWith(
          status: SubscriptionPurchaseStatus.purchased,
          pendingCompletePurchase: true,
        );
        repository.purchaseController.add(purchased);
        await Future<void>.delayed(const Duration(milliseconds: 20));

        expect(bloc.state.status, SubscriptionPageStatus.purchased);
        expect(bloc.state.isPremiumActive, isTrue);
        expect(repository.savedPurchases.length, 2);
        expect(
          repository.savedPurchases.last.status,
          SubscriptionPurchaseStatus.purchased,
        );
        expect(repository.completedPurchases.length, 1);
        expect(repository.completedPurchases.single.purchaseId, 'tx-100');
      },
    );

    test('handles canceled purchase without saving to Firestore', () async {
      bloc.add(const SubscriptionInitializedEvent());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final canceled = SubscriptionPurchaseEntity(
        purchaseId: 'tx-canceled',
        productId: SubscriptionProductIds.annual,
        userId: 'uid-abc',
        status: SubscriptionPurchaseStatus.canceled,
        platform: 'ios',
        updatedAt: DateTime.utc(2026, 12, 17, 22, 5, 0),
        pendingCompletePurchase: true,
      );

      repository.purchaseController.add(canceled);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.status, SubscriptionPageStatus.loaded);
      expect(bloc.state.feedback, SubscriptionUiFeedback.purchaseCanceled);
      expect(repository.savedPurchases, isEmpty);
      expect(repository.completedPurchases.length, 1);
    });

    test('emits storeUnavailable error when store is unavailable', () async {
      repository.storeAvailable = false;

      bloc.add(const SubscriptionInitializedEvent());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.status, SubscriptionPageStatus.error);
      expect(bloc.state.isStoreAvailable, isFalse);
      expect(bloc.state.error, SubscriptionUiError.storeUnavailable);
    });

    test('calls restorePurchases on restore event', () async {
      bloc.add(const SubscriptionInitializedEvent());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      bloc.add(const SubscriptionRestoreRequestedEvent());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(repository.restoreCalled, isTrue);
      expect(bloc.state.feedback, SubscriptionUiFeedback.restoreCompleted);
    });
  });
}
