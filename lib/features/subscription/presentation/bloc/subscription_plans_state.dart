import 'package:equatable/equatable.dart';
import '../../domain/entities/subscription_plan.dart';

/// Base class for subscription plans states
abstract class SubscriptionPlansState extends Equatable {
  const SubscriptionPlansState();

  @override
  List<Object?> get props => [];
}

/// Initial state before fetching plans
class SubscriptionPlansInitial extends SubscriptionPlansState {
  const SubscriptionPlansInitial();
}

/// State when plans are being fetched
class SubscriptionPlansLoading extends SubscriptionPlansState {
  const SubscriptionPlansLoading();
}

/// State when plans have been successfully loaded
class SubscriptionPlansLoaded extends SubscriptionPlansState {
  final List<SubscriptionPlan> plans;

  const SubscriptionPlansLoaded(this.plans);

  @override
  List<Object?> get props => [plans];
}

/// State when an error occurs while fetching plans
class SubscriptionPlansError extends SubscriptionPlansState {
  final String message;

  const SubscriptionPlansError(this.message);

  @override
  List<Object?> get props => [message];
}

