import 'package:equatable/equatable.dart';
import '../../domain/entities/subscription_plan.dart';

/// Base class for subscription states
abstract class SubscriptionState extends Equatable {
  const SubscriptionState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any action
class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

/// State when subscription is being loaded or processed
class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

/// State when subscription has been loaded
class SubscriptionLoaded extends SubscriptionState {
  final SubscriptionPlan plan;
  final DateTime purchaseDate;

  const SubscriptionLoaded(this.plan, this.purchaseDate);

  @override
  List<Object?> get props => [plan, purchaseDate];
}

/// State when subscription has been successfully purchased
class SubscriptionPurchased extends SubscriptionState {
  final SubscriptionPlan plan;
  final DateTime purchaseDate;

  const SubscriptionPurchased(this.plan, this.purchaseDate);

  @override
  List<Object?> get props => [plan, purchaseDate];
}

/// State when there's no active subscription
class SubscriptionEmpty extends SubscriptionState {
  const SubscriptionEmpty();
}

/// State when an error occurs
class SubscriptionError extends SubscriptionState {
  final String message;

  const SubscriptionError(this.message);

  @override
  List<Object?> get props => [message];
}
