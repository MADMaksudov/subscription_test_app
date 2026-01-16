import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_subscription_status.dart';
import '../../domain/usecases/purchase_subscription.dart';
import '../../domain/repositories/subscription_repository.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';

/// BLoC for managing subscription state and business logic
class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final GetSubscriptionStatus getSubscriptionStatus;
  final PurchaseSubscription purchaseSubscription;
  final SubscriptionRepository repository;

  SubscriptionBloc({
    required this.getSubscriptionStatus,
    required this.purchaseSubscription,
    required this.repository,
  }) : super(const SubscriptionInitial()) {
    on<LoadSubscription>(_onLoadSubscription);
    on<PurchaseSubscriptionEvent>(_onPurchaseSubscription);
    on<ClearSubscriptionEvent>(_onClearSubscription);
  }

  /// Handles loading subscription from storage
  Future<void> _onLoadSubscription(
    LoadSubscription event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(const SubscriptionLoading());

    try {
      final result = await getSubscriptionStatus();
      
      if (result != null) {
        final (plan, purchaseDate) = result;
        emit(SubscriptionLoaded(plan, purchaseDate));
      } else {
        emit(const SubscriptionEmpty());
      }
    } catch (e) {
      emit(SubscriptionError('Failed to load subscription: ${e.toString()}'));
    }
  }

  /// Handles purchasing a subscription
  Future<void> _onPurchaseSubscription(
    PurchaseSubscriptionEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(const SubscriptionLoading());

    try {
      await purchaseSubscription(event.plan);
      final now = DateTime.now();
      emit(SubscriptionPurchased(event.plan, now));
    } catch (e) {
      emit(SubscriptionError('Failed to purchase subscription: ${e.toString()}'));
    }
  }

  /// Handles clearing subscription (for testing/debugging)
  Future<void> _onClearSubscription(
    ClearSubscriptionEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(const SubscriptionLoading());

    try {
      await repository.clearSubscription();
      // Also clear onboarding status so user sees onboarding again
      await repository.clearOnboardingStatus();
      emit(const SubscriptionEmpty());
    } catch (e) {
      emit(SubscriptionError('Failed to clear subscription: ${e.toString()}'));
    }
  }
}
