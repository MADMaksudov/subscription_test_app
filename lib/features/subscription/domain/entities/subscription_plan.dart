import 'package:equatable/equatable.dart';

/// Entity representing a subscription plan available for purchase
class SubscriptionPlan extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String duration; // 'monthly' or 'yearly'
  final int? discountPercentage;
  final List<String> features;

  const SubscriptionPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    this.discountPercentage,
    required this.features,
  });

  bool get isYearly => duration.toLowerCase() == 'yearly';
  bool get isMonthly => duration.toLowerCase() == 'monthly';

  String get priceDisplay {
    if (isMonthly) {
      return '\$${price.toStringAsFixed(2)}/month';
    } else if (isYearly) {
      return '\$${price.toStringAsFixed(2)}/year';
    }
    return '\$${price.toStringAsFixed(2)}';
  }

  @override
  List<Object?> get props => [id, name, description, price, duration, discountPercentage, features];
}

