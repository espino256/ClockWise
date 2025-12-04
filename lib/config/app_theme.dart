import 'package:flutter/material.dart';

class AppTheme {
  // Brown/Warm Color Palette
  static const Color darkBrown = Color(0xFF2C1810);
  static const Color mediumBrown = Color(0xFF4A2C1A);
  static const Color lightBrown = Color(0xFF6B4423);
  static const Color warmOrange = Color(0xFFD4845C);
  static const Color lightOrange = Color(0xFFE8A87C);
  static const Color cream = Color(0xFFF5E6D3);
  
  // Gradient Backgrounds
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A0F0A), // Very dark brown
      Color(0xFF2C1810), // Dark brown
      Color(0xFF3D2314), // Medium dark brown
    ],
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [
      Color(0xFFD4845C), // Warm orange
      Color(0xFFC97850), // Darker orange
    ],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [
      Color(0xFFD4845C), // Warm orange
      Color(0xFFE8A87C), // Light orange
    ],
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [
      Color(0xFF8B5A3C), // Brown
      Color(0xFFD4845C), // Orange
    ],
  );

  // Glass Effect Colors
  static Color glassBackground = Colors.white.withOpacity(0.08);
  static Color glassBorder = Colors.white.withOpacity(0.15);
  
  // Text Colors
  static const Color primaryText = Colors.white;
  static Color secondaryText = Colors.white.withOpacity(0.7);
  static Color hintText = Colors.white.withOpacity(0.5);

  // Box Shadow for Glow Effect
  static List<BoxShadow> glowShadow(Color color) {
    return [
      BoxShadow(
        color: color.withOpacity(0.4),
        blurRadius: 30,
        spreadRadius: 5,
      ),
    ];
  }

  // Glass Card Decoration
  static BoxDecoration glassDecoration({
    BorderRadius? borderRadius,
    Color? color,
  }) {
    return BoxDecoration(
      color: color ?? glassBackground,
      borderRadius: borderRadius ?? BorderRadius.circular(20),
      border: Border.all(
        color: glassBorder,
        width: 1.5,
      ),
    );
  }
}
