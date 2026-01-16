import '../../domain/entities/subscription_plan.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/subscription_local_datasource.dart';
import '../models/subscription_plan_model.dart';

/// Implementation of SubscriptionRepository using local data source
class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionLocalDataSource localDataSource;

  SubscriptionRepositoryImpl(this.localDataSource);

  @override
  Future<void> savePurchasedSubscription(SubscriptionPlan plan, DateTime purchaseDate) async {
    final planModel = plan is SubscriptionPlanModel 
        ? plan 
        : SubscriptionPlanModel(
            id: plan.id,
            name: plan.name,
            description: plan.description,
            price: plan.price,
            duration: plan.duration,
            discountPercentage: plan.discountPercentage,
            features: plan.features,
          );
    await localDataSource.savePurchasedSubscription(planModel, purchaseDate);
  }

  @override
  Future<(SubscriptionPlan, DateTime)?> getPurchasedSubscription() async {
    final purchased = await localDataSource.getPurchasedSubscription();
    if (purchased == null) return null;
    return (purchased.plan, purchased.purchaseDate);
  }

  @override
  Future<void> clearSubscription() async {
    await localDataSource.clearSubscription();
  }

  @override
  Future<bool> hasSubscription() async {
    return await localDataSource.hasSubscription();
  }

  @override
  Future<void> setOnboardingSeen() async {
    await localDataSource.setOnboardingSeen();
  }

  @override
  Future<bool> hasSeenOnboarding() async {
    return await localDataSource.hasSeenOnboarding();
  }

  @override
  Future<void> clearOnboardingStatus() async {
    await localDataSource.clearOnboardingStatus();
  }
}

