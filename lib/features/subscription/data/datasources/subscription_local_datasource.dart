import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/constants/storage_keys.dart';
import '../models/purchased_subscription_model.dart';
import '../models/subscription_plan_model.dart';

/// Local data source for subscription data using secure storage
class SubscriptionLocalDataSource {
  final FlutterSecureStorage secureStorage;

  SubscriptionLocalDataSource(this.secureStorage);

  /// Saves purchased subscription data to secure storage
  Future<void> savePurchasedSubscription(SubscriptionPlanModel plan, DateTime purchaseDate) async {
    final model = PurchasedSubscriptionModel(plan: plan, purchaseDate: purchaseDate);
    final jsonString = model.toJsonString();
    await secureStorage.write(
      key: StorageKeys.subscriptionData,
      value: jsonString,
    );
  }

  /// Retrieves purchased subscription data from secure storage
  /// Returns null if no data exists or if there's an error
  Future<PurchasedSubscriptionModel?> getPurchasedSubscription() async {
    try {
      final jsonString = await secureStorage.read(
        key: StorageKeys.subscriptionData,
      );

      if (jsonString == null) {
        return null;
      }

      return PurchasedSubscriptionModel.fromJsonString(jsonString);
    } catch (e) {
      // Return null if there's any error parsing the data
      return null;
    }
  }

  /// Clears subscription data from secure storage
  Future<void> clearSubscription() async {
    await secureStorage.delete(key: StorageKeys.subscriptionData);
  }

  /// Checks if subscription data exists
  Future<bool> hasSubscription() async {
    final jsonString = await secureStorage.read(
      key: StorageKeys.subscriptionData,
    );
    return jsonString != null;
  }

  /// Marks that user has seen onboarding
  Future<void> setOnboardingSeen() async {
    await secureStorage.write(
      key: StorageKeys.hasSeenOnboarding,
      value: 'true',
    );
  }

  /// Checks if user has seen onboarding
  Future<bool> hasSeenOnboarding() async {
    final value = await secureStorage.read(
      key: StorageKeys.hasSeenOnboarding,
    );
    return value == 'true';
  }

  /// Clears onboarding status (for testing/reset)
  Future<void> clearOnboardingStatus() async {
    await secureStorage.delete(key: StorageKeys.hasSeenOnboarding);
  }
}

