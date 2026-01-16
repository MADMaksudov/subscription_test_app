import '../entities/subscription_plan.dart';
import '../repositories/subscription_repository.dart';

/// Use case for purchasing a subscription
class PurchaseSubscription {
  final SubscriptionRepository repository;

  PurchaseSubscription(this.repository);

  /// Executes the purchase subscription use case
  /// 
  /// Saves the purchased subscription plan to storage
  Future<void> call(SubscriptionPlan plan) async {
    await repository.savePurchasedSubscription(plan, DateTime.now());
  }
}
