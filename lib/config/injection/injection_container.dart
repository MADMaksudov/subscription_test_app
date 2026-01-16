import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../../features/subscription/data/datasources/subscription_local_datasource.dart';
import '../../features/subscription/data/datasources/subscription_remote_datasource.dart';
import '../../features/subscription/data/repositories/subscription_repository_impl.dart';
import '../../features/subscription/data/repositories/subscription_plan_repository_impl.dart';
import '../../features/subscription/domain/repositories/subscription_repository.dart';
import '../../features/subscription/domain/repositories/subscription_plan_repository.dart';
import '../../features/subscription/domain/usecases/get_subscription_status.dart';
import '../../features/subscription/domain/usecases/purchase_subscription.dart';
import '../../features/subscription/domain/usecases/get_subscription_plans.dart';
import '../../features/subscription/presentation/bloc/subscription_bloc.dart';
import '../../features/subscription/presentation/bloc/subscription_plans_bloc.dart';

/// Service locator for dependency injection
final serviceLocator = GetIt.instance;

/// Initialize all dependencies
Future<void> initializeDependencies() async {
  // External dependencies
  serviceLocator.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
    ),
  );

  serviceLocator.registerLazySingleton<http.Client>(
    () => http.Client(),
  );

  // Data sources
  serviceLocator.registerLazySingleton<SubscriptionLocalDataSource>(
    () => SubscriptionLocalDataSource(serviceLocator()),
  );

  serviceLocator.registerLazySingleton<SubscriptionRemoteDataSource>(
    () => SubscriptionRemoteDataSource(serviceLocator()),
  );

  // Repositories
  serviceLocator.registerLazySingleton<SubscriptionRepository>(
    () => SubscriptionRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerLazySingleton<SubscriptionPlanRepository>(
    () => SubscriptionPlanRepositoryImpl(serviceLocator()),
  );

  // Use cases
  serviceLocator.registerLazySingleton<GetSubscriptionStatus>(
    () => GetSubscriptionStatus(serviceLocator()),
  );

  serviceLocator.registerLazySingleton<PurchaseSubscription>(
    () => PurchaseSubscription(serviceLocator()),
  );

  serviceLocator.registerLazySingleton<GetSubscriptionPlans>(
    () => GetSubscriptionPlans(serviceLocator()),
  );

  // BLoC
  serviceLocator.registerFactory<SubscriptionBloc>(
    () => SubscriptionBloc(
      getSubscriptionStatus: serviceLocator(),
      purchaseSubscription: serviceLocator(),
      repository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory<SubscriptionPlansBloc>(
    () => SubscriptionPlansBloc(
      getSubscriptionPlans: serviceLocator(),
    ),
  );
}

