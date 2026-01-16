import '../entities/subscription_plan.dart';

/// Repository interface for subscription plan operations
abstract class SubscriptionPlanRepository {
  /// Fetches available subscription plans from the backend
  Future<List<SubscriptionPlan>> getSubscriptionPlans();
}

