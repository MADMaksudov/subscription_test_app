import '../entities/subscription_plan.dart';
import '../repositories/subscription_plan_repository.dart';

/// Use case for fetching available subscription plans
class GetSubscriptionPlans {
  final SubscriptionPlanRepository repository;

  GetSubscriptionPlans(this.repository);

  /// Executes the get subscription plans use case
  /// 
  /// Returns a list of available subscription plans from the backend
  Future<List<SubscriptionPlan>> call() async {
    return await repository.getSubscriptionPlans();
  }
}

