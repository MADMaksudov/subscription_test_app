import '../../domain/entities/subscription_plan.dart';
import '../../domain/repositories/subscription_plan_repository.dart';
import '../datasources/subscription_remote_datasource.dart';

/// Implementation of SubscriptionPlanRepository using remote data source
class SubscriptionPlanRepositoryImpl implements SubscriptionPlanRepository {
  final SubscriptionRemoteDataSource remoteDataSource;

  SubscriptionPlanRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<SubscriptionPlan>> getSubscriptionPlans() async {
    try {
      return await remoteDataSource.getSubscriptionPlans();
    } catch (e) {
      throw Exception('Failed to fetch subscription plans: $e');
    }
  }
}

