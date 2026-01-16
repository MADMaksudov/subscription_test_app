import 'package:equatable/equatable.dart';
import '../../domain/entities/subscription_plan.dart';

/// Base class for subscription events
abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load existing subscription from storage
class LoadSubscription extends SubscriptionEvent {
  const LoadSubscription();
}

/// Event to purchase a subscription
class PurchaseSubscriptionEvent extends SubscriptionEvent {
  final SubscriptionPlan plan;

  const PurchaseSubscriptionEvent(this.plan);

  @override
  List<Object?> get props => [plan];
}

/// Event to clear/reset subscription (for testing)
class ClearSubscriptionEvent extends SubscriptionEvent {
  const ClearSubscriptionEvent();
}
