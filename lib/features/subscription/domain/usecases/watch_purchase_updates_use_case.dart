import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class WatchPurchaseUpdatesUseCase {
  final SubscriptionRepository repository;

  WatchPurchaseUpdatesUseCase({required this.repository});

  Stream<SubscriptionPurchaseEntity> call() {
    return repository.purchaseStream;
  }
}
