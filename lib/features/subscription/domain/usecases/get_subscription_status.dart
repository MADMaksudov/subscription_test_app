import '../entities/subscription_plan.dart';
import '../repositories/subscription_repository.dart';

/// Use case for retrieving subscription status
class GetSubscriptionStatus {
  final SubscriptionRepository repository;

  GetSubscriptionStatus(this.repository);

  /// Executes the get subscription status use case
  /// 
  /// Returns the purchased subscription plan and purchase date, or null if none exists
  Future<(SubscriptionPlan, DateTime)?> call() async {
    return await repository.getPurchasedSubscription();
  }
}
