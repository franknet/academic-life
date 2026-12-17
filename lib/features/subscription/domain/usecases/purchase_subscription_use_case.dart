import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class PurchaseSubscriptionUseCase {
  final SubscriptionRepository repository;

  PurchaseSubscriptionUseCase({required this.repository});

  Future<void> call(SubscriptionProductEntity product) async {
    return repository.purchaseSubscription(product);
  }
}
