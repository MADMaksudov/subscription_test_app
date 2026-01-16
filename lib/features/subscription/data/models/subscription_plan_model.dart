import 'dart:convert';
import '../../domain/entities/subscription_plan.dart';

/// Data model for SubscriptionPlan that extends the domain entity
class SubscriptionPlanModel extends SubscriptionPlan {
  const SubscriptionPlanModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.duration,
    super.discountPercentage,
    required super.features,
  });

  /// Creates model from JSON map
  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      duration: json['duration'] as String,
      discountPercentage: json['discount_percentage'] as int?,
      features: (json['features'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );
  }

  /// Converts model to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'duration': duration,
      'discount_percentage': discountPercentage,
      'features': features,
    };
  }

  /// Converts JSON string to model
  factory SubscriptionPlanModel.fromJsonString(String jsonString) {
    return SubscriptionPlanModel.fromJson(
      json.decode(jsonString) as Map<String, dynamic>,
    );
  }

  /// Converts model to JSON string
  String toJsonString() {
    return json.encode(toJson());
  }

  /// Creates a list of models from JSON array
  static List<SubscriptionPlanModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => SubscriptionPlanModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

