import 'package:flutter/material.dart';

/// App color constants for the luxury gold/dark theme
class AppColors {
  // Gold colors
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color lightGold = Color(0xFFFFD700);
  static const Color darkGold = Color(0xFFB8941E);
  
  // Dark backgrounds
  static const Color primaryDark = Color(0xFF0D0D0D);
  static const Color secondaryDark = Color(0xFF1A1A1A);
  static const Color surfaceDark = Color(0xFF262626);
  
  // Accent colors
  static const Color accentLight = Color(0xFFFFF8E1);
  static const Color error = Color(0xFFCF6679);
  static const Color success = Color(0xFF4CAF50);
  
  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textGold = Color(0xFFD4AF37);
  
  // Gradient colors
  static const LinearGradient goldGradient = LinearGradient(
    colors: [primaryGold, lightGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient darkGradient = LinearGradient(
    colors: [primaryDark, secondaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient luxuryGradient = LinearGradient(
    colors: [
      Color(0xFF1A1A1A),
      Color(0xFF2A2A2A),
      Color(0xFF1A1A1A),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.5, 1.0],
  );
}

