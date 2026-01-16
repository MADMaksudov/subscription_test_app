import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/injection/injection_container.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_gradient_background.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../features/subscription/domain/repositories/subscription_repository.dart';
import '../widgets/welcome_animation.dart';

/// Onboarding page with welcome animation and navigation to paywall
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _subtitleController;
  late Animation<double> _subtitleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Delay subtitle animation
    _subtitleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _subtitleAnimation = CurvedAnimation(
      parent: _subtitleController,
      curve: Curves.easeIn,
    );

    // Start subtitle animation after welcome animation
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _subtitleController.forward();
      }
    });
  }

  @override
  void dispose() {
    _subtitleController.dispose();
    super.dispose();
  }

  Future<void> _handleNext() async {
    // Mark onboarding as seen before navigating
    await serviceLocator<SubscriptionRepository>().setOnboardingSeen();
    if (!mounted) return;
    context.go('/paywall');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                // Welcome animation
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: const WelcomeAnimation(),
                ),
                SizedBox(height: 32.h),
                // Subtitle with fade-in animation
                FadeTransition(
                  opacity: _subtitleAnimation,
                  child: Text(
                    'Experience Premium Features',
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: AppColors.textSecondary,
                      letterSpacing: 1.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const Spacer(flex: 2),
                
                // Decorative gold line
                FadeTransition(
                  opacity: _subtitleAnimation,
                  child: Container(
                    width: 80.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      gradient: AppColors.goldGradient,
                      borderRadius: BorderRadius.circular(2.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryGold.withValues(alpha: 0.5),
                          blurRadius: 10.r,
                          spreadRadius: 2.r,
                        ),
                      ],
                    ),
                  ),
                ),
                
                SizedBox(height: 48.h),
                
                // Next button
                FadeTransition(
                  opacity: _subtitleAnimation,
                  child: GradientButton(
                    text: 'NEXT',
                    onPressed: _handleNext,
                    width: double.infinity,
                  ),
                ),
                
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

