import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../models/subscription_plan_model.dart';

/// Remote data source for subscription plans
class SubscriptionRemoteDataSource {
  final http.Client client;

  SubscriptionRemoteDataSource(this.client);

  /// Fetches subscription plans from the backend
  /// For now, returns mock data. Replace with actual API call when backend is ready.
  Future<List<SubscriptionPlanModel>> getSubscriptionPlans() async {
    if (ApiConstants.useMockData) {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Return mock data
      return _getMockSubscriptionPlans();
    }

    try {
      final response = await client.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.subscriptionPlans}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body) as List<dynamic>;
        return SubscriptionPlanModel.fromJsonList(jsonList);
      } else {
        throw Exception('Failed to load subscription plans: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching subscription plans: $e');
    }
  }

  /// Mock subscription plans data
  List<SubscriptionPlanModel> _getMockSubscriptionPlans() {
    return [
      const SubscriptionPlanModel(
        id: 'monthly_plan',
        name: 'Monthly',
        description: 'Perfect for trying out premium features. Cancel anytime.',
        price: 9.99,
        duration: 'monthly',
        features: [
          'Unlimited access to all features',
          'Priority customer support',
          'No ads, premium experience',
          'Cancel anytime',
        ],
      ),
      const SubscriptionPlanModel(
        id: 'yearly_plan',
        name: 'Yearly',
        description: 'Best value! Save 33% with annual billing. Full access to all features.',
        price: 79.99,
        duration: 'yearly',
        discountPercentage: 33,
        features: [
          'Unlimited access to all features',
          'Priority customer support',
          'No ads, premium experience',
          'Cancel anytime',
          'Best value - Save 33%',
          'Annual billing',
        ],
      ),
    ];
  }
}

