import 'dart:convert';
import '../../domain/entities/subscription_plan.dart';
import 'subscription_plan_model.dart';

/// Model for storing a purchased subscription with metadata
class PurchasedSubscriptionModel {
  final SubscriptionPlan plan;
  final DateTime purchaseDate;

  const PurchasedSubscriptionModel({
    required this.plan,
    required this.purchaseDate,
  });

  /// Creates model from JSON map
  factory PurchasedSubscriptionModel.fromJson(Map<String, dynamic> json) {
    return PurchasedSubscriptionModel(
      plan: SubscriptionPlanModel.fromJson(json['plan'] as Map<String, dynamic>),
      purchaseDate: DateTime.parse(json['purchase_date'] as String),
    );
  }

  /// Converts model to JSON map
  Map<String, dynamic> toJson() {
    return {
      'plan': (plan as SubscriptionPlanModel).toJson(),
      'purchase_date': purchaseDate.toIso8601String(),
    };
  }

  /// Converts JSON string to model
  factory PurchasedSubscriptionModel.fromJsonString(String jsonString) {
    return PurchasedSubscriptionModel.fromJson(
      json.decode(jsonString) as Map<String, dynamic>,
    );
  }

  /// Converts model to JSON string
  String toJsonString() {
    return json.encode(toJson());
  }
}

