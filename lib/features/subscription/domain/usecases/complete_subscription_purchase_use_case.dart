import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class CompleteSubscriptionPurchaseUseCase {
  final SubscriptionRepository repository;

  CompleteSubscriptionPurchaseUseCase({required this.repository});

  Future<void> call(SubscriptionPurchaseEntity purchase) async {
    return repository.completePurchase(purchase);
  }
}
