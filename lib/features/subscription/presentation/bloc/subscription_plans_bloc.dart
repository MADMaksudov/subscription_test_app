import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_subscription_plans.dart';
import 'subscription_plans_event.dart';
import 'subscription_plans_state.dart';

/// BLoC for managing subscription plans state
class SubscriptionPlansBloc extends Bloc<SubscriptionPlansEvent, SubscriptionPlansState> {
  final GetSubscriptionPlans getSubscriptionPlans;

  SubscriptionPlansBloc({
    required this.getSubscriptionPlans,
  }) : super(const SubscriptionPlansInitial()) {
    on<FetchSubscriptionPlans>(_onFetchSubscriptionPlans);
  }

  /// Handles fetching subscription plans from backend
  Future<void> _onFetchSubscriptionPlans(
    FetchSubscriptionPlans event,
    Emitter<SubscriptionPlansState> emit,
  ) async {
    emit(const SubscriptionPlansLoading());

    try {
      final plans = await getSubscriptionPlans();
      emit(SubscriptionPlansLoaded(plans));
    } catch (e) {
      emit(SubscriptionPlansError('Failed to load subscription plans: ${e.toString()}'));
    }
  }
}

