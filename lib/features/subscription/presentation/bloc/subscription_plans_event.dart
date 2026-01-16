import 'package:equatable/equatable.dart';

/// Base class for subscription plans events
abstract class SubscriptionPlansEvent extends Equatable {
  const SubscriptionPlansEvent();

  @override
  List<Object?> get props => [];
}

/// Event to fetch subscription plans from backend
class FetchSubscriptionPlans extends SubscriptionPlansEvent {
  const FetchSubscriptionPlans();
}

