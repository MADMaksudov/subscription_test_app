import '../entities/subscription_plan.dart';

/// Repository interface for subscription data operations
abstract class SubscriptionRepository {
  /// Saves a purchased subscription to storage
  Future<void> savePurchasedSubscription(SubscriptionPlan plan, DateTime purchaseDate);

  /// Retrieves the current purchased subscription from storage
  /// Returns null if no subscription exists
  Future<(SubscriptionPlan, DateTime)?> getPurchasedSubscription();

  /// Clears the current subscription from storage
  Future<void> clearSubscription();

  /// Checks if a subscription exists
  Future<bool> hasSubscription();

  /// Marks that user has seen onboarding
  Future<void> setOnboardingSeen();

  /// Checks if user has seen onboarding
  Future<bool> hasSeenOnboarding();

  /// Clears onboarding status
  Future<void> clearOnboardingStatus();
}

