import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class WatchActiveSubscriptionUseCase {
  final SubscriptionRepository repository;

  WatchActiveSubscriptionUseCase({required this.repository});

  Stream<SubscriptionPurchaseEntity?> call() {
    return repository.watchActiveSubscription();
  }
}
