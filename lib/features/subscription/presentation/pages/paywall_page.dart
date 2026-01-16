import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_gradient_background.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../domain/entities/subscription_plan.dart';
import '../bloc/subscription_bloc.dart';
import '../bloc/subscription_event.dart';
import '../bloc/subscription_state.dart';
import '../bloc/subscription_plans_bloc.dart';
import '../bloc/subscription_plans_event.dart';
import '../bloc/subscription_plans_state.dart';
import '../widgets/subscription_plan_card.dart';

/// Paywall page with subscription options
class PaywallPage extends StatefulWidget {
  const PaywallPage({super.key});

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  SubscriptionPlan? _selectedPlan;

  @override
  void initState() {
    super.initState();
    // Fetch subscription plans when page loads
    context.read<SubscriptionPlansBloc>().add(const FetchSubscriptionPlans());
  }

  void _handlePurchase() {
    if (_selectedPlan == null) return;

    context.read<SubscriptionBloc>().add(PurchaseSubscriptionEvent(_selectedPlan!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: BlocConsumer<SubscriptionBloc, SubscriptionState>(
            listener: (context, state) {
              if (state is SubscriptionPurchased) {
                // Navigate to main screen after successful purchase
                context.go('/main');
              } else if (state is SubscriptionError) {
                // Show error message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            builder: (context, subscriptionState) {
              final isLoading = subscriptionState is SubscriptionLoading;

              return BlocBuilder<SubscriptionPlansBloc, SubscriptionPlansState>(
                builder: (context, plansState) {
                  if (plansState is SubscriptionPlansLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primaryGold,
                        ),
                      ),
                    );
                  }

                  if (plansState is SubscriptionPlansError) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 64.sp,
                              color: AppColors.error,
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              plansState.message,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.textPrimary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 24.h),
                            ElevatedButton(
                              onPressed: () {
                                context.read<SubscriptionPlansBloc>().add(
                                      const FetchSubscriptionPlans(),
                                    );
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (plansState is! SubscriptionPlansLoaded) {
                    return const SizedBox();
                  }

                  final plans = plansState.plans;
                  
                  // Auto-select yearly plan by default if available
                  if (_selectedPlan == null && plans.isNotEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) {
                        setState(() {
                          // Find yearly plan or default to first plan
                          SubscriptionPlan? yearlyPlan;
                          for (final plan in plans) {
                            if (plan.isYearly) {
                              yearlyPlan = plan;
                              break;
                            }
                          }
                          _selectedPlan = yearlyPlan ?? plans.first;
                        });
                      }
                    });
                  }

                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 24.h),
                          
                          // Title
                          Text(
                            'Choose Your\nSubscription',
                            style: TextStyle(
                              fontSize: 40.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                              height: 1.2,
                            ),
                          ),
                          
                          SizedBox(height: 8.h),
                          
                          // Subtitle
                          Text(
                            'Unlock premium features and elevate your experience',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                          
                          SizedBox(height: 40.h),
                          
                          // Subscription plan cards
                          ...plans.map((plan) {
                            final isLast = plan == plans.last;
                            return Column(
                              children: [
                                SubscriptionPlanCard(
                                  plan: plan,
                                  isSelected: _selectedPlan?.id == plan.id,
                                  onTap: isLoading
                                      ? () {}
                                      : () {
                                          setState(() {
                                            _selectedPlan = plan;
                                          });
                                        },
                                ),
                                if (!isLast) SizedBox(height: 20.h),
                              ],
                            );
                          }),
                          
                          SizedBox(height: 32.h),
                          
                          // Features list
                          if (_selectedPlan != null && _selectedPlan!.features.isNotEmpty)
                            Container(
                              padding: EdgeInsets.all(20.w),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceDark.withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(15.r),
                                border: Border.all(
                                  color: AppColors.primaryGold.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: _selectedPlan!.features
                                    .map((feature) => Column(
                                          children: [
                                            _buildFeatureItem(feature),
                                            if (feature != _selectedPlan!.features.last)
                                              SizedBox(height: 12.h),
                                          ],
                                        ))
                                    .toList(),
                              ),
                            ),
                          
                          SizedBox(height: 24.h),
                          
                          // Continue button
                          GradientButton(
                            text: 'CONTINUE',
                            onPressed: (isLoading || _selectedPlan == null)
                                ? () {}
                                : _handlePurchase,
                            width: double.infinity,
                            isLoading: isLoading,
                          ),
                          
                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Row(
      children: [
        Container(
          width: 6.w,
          height: 6.h,
          decoration: const BoxDecoration(
            gradient: AppColors.goldGradient,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
