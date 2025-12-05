import 'package:flutter/material.dart';

/// Application gradient constants
class AppGradients {
  // Main Gradient - Light, modern, and unique
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF0E6FF), // Light lavender
      Color(0xFFE8D5FF), // Light purple
      Color(0xFFD9CCFF), // Light violet
      Color(0xFFE6F0FF), // Light blue tint
    ],
    stops: [0.0, 0.3, 0.6, 1.0],
  );

  // Alternative light gradient for variations
  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [
      Color(0xFFFFF5E6), // Light peach
      Color(0xFFFFEFD9), // Light cream
      Color(0xFFF0E6FF), // Light lavender
    ],
  );

  // Box Gradient (if needed for variations)
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF0E6FF), Color(0xFFE8D5FF)],
  );
}
