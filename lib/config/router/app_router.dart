import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/subscription/presentation/pages/paywall_page.dart';
import '../../features/subscription/presentation/pages/main_page.dart';
import '../../features/subscription/presentation/bloc/subscription_plans_bloc.dart';
import '../injection/injection_container.dart';
import '../../features/subscription/domain/repositories/subscription_repository.dart';

/// Application router configuration using go_router
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (BuildContext context, GoRouterState state) async {
      // Check if user has an active subscription
      final repository = serviceLocator<SubscriptionRepository>();
      final hasSubscription = await repository.hasSubscription();
      final hasSeenOnboarding = await repository.hasSeenOnboarding();
      
      final isOnboarding = state.matchedLocation == '/';
      final isPaywall = state.matchedLocation == '/paywall';
      final isMain = state.matchedLocation == '/main';
      
      // If user has subscription and trying to access onboarding or paywall,
      // redirect to main
      if (hasSubscription && (isOnboarding || isPaywall)) {
        return '/main';
      }
      
      // If user doesn't have subscription and trying to access main,
      // redirect to onboarding
      if (!hasSubscription && isMain) {
        return '/';
      }
      
      // If user hasn't seen onboarding and trying to access paywall,
      // redirect to onboarding
      if (!hasSeenOnboarding && isPaywall) {
        return '/';
      }
      
      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'onboarding',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/paywall',
        name: 'paywall',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: BlocProvider(
            create: (context) => serviceLocator<SubscriptionPlansBloc>(),
            child: const PaywallPage(),
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;
            
            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );
            
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/main',
        name: 'main',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const MainPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutBack,
                  ),
                ),
                child: child,
              ),
            );
          },
        ),
      ),
    ],
  );
}

