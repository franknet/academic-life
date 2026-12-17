import 'package:academic_life/features/subscription/data/subscription_mock_repository_impl.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_ids.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SubscriptionMockRepositoryImpl', () {
    late SubscriptionMockRepositoryImpl repository;

    setUp(() {
      repository = SubscriptionMockRepositoryImpl(
        simulatedDelay: Duration.zero,
      );
    });

    tearDown(() {
      repository.dispose();
    });

    test('implements SubscriptionRepository and returns mock products', () async {
      expect(repository, isA<SubscriptionRepository>());
      expect(await repository.isStoreAvailable(), isTrue);

      final products = await repository.getProducts();
      expect(products.length, 2);
      expect(
        products.map((p) => p.id),
        containsAll([
          SubscriptionProductIds.monthly,
          SubscriptionProductIds.annual,
        ]),
      );

      final annual = products.firstWhere(
        (p) => p.billingCycle == SubscriptionBillingCycle.annual,
      );
      expect(annual.discountPercentage, 20);
    });

    test('emits pending then purchased updates and completes/restores', () async {
      final products = await repository.getProducts();
      final annual = products.firstWhere(
        (p) => p.billingCycle == SubscriptionBillingCycle.annual,
      );

      final emittedStatuses = <SubscriptionPurchaseStatus>[];
      final emittedPurchases = <SubscriptionPurchaseEntity>[];
      final sub = repository.purchaseStream.listen((purchase) {
        emittedStatuses.add(purchase.status);
        emittedPurchases.add(purchase);
      });

      await repository.purchaseSubscription(annual);
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(emittedStatuses, [
        SubscriptionPurchaseStatus.pending,
        SubscriptionPurchaseStatus.purchased,
      ]);

      final purchased = emittedPurchases.last;
      await repository.savePurchase(purchased);
      await repository.completePurchase(purchased);

      expect(repository.completedPurchaseIds, contains(purchased.purchaseId));

      await repository.restorePurchases();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(emittedStatuses.last, SubscriptionPurchaseStatus.restored);

      await sub.cancel();
    });
  });
}
