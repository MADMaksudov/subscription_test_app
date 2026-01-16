import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

/// A widget that creates a pulsing gradient effect
class PulsingGradient extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const PulsingGradient({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  State<PulsingGradient> createState() => _PulsingGradientState();
}

class _PulsingGradientState extends State<PulsingGradient>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _opacityAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: widget.borderRadius ?? BorderRadius.circular(15.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryGold.withValues(alpha: 0.3),
                    blurRadius: 20.r,
                    spreadRadius: 5.r,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

