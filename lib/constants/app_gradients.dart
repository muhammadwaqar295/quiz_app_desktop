import 'package:flutter/material.dart';

/// Application gradient constants - Premium Dark Luxury Gradients
class AppGradients {
  // ============ BUTTON GRADIENTS - Soft, Elegant ============
  // Primary button gradient (Royal Blue)
  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1E3A8A), // Deep Royal Blue
      Color(0xFF2563EB), // Medium Royal Blue
    ],
  );

  // Accent button gradient (Gold - for highlights)
  static const LinearGradient accentButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFD4AF37), // Gold
      Color(0xFFE5C158), // Light Gold
    ],
  );

  // Secondary button gradient (Teal)
  static const LinearGradient secondaryButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF14B8A6), // Muted Teal
      Color(0xFF2DD4BF), // Light Teal
    ],
  );

  // ============ CARD GRADIENTS - Glassmorphism Effect ============
  // Subtle gradient with depth for premium cards
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1F2E), // Base surface
      Color(0xFF242D3D), // Slightly lighter
    ],
    stops: [0.0, 1.0],
  );

  // Accent-tinted card gradient (subtle teal)
  static const LinearGradient accentCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1F2E), // Base
      Color(0xFF1F2E3E), // Teal tint
    ],
    stops: [0.0, 1.0],
  );

  // Gold accent glow (for ranking/score highlights)
  static const LinearGradient goldGlowGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFD4AF37), // Gold
      Color(0xFFA0860F), // Dark Gold
    ],
  );

  // ============ BACKGROUND GRADIENTS ============
  // Main app background (subtle dark gradient)
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0F1419), // Deep Charcoal
      Color(0xFF141B26), // Slightly lighter charcoal
    ],
    stops: [0.0, 1.0],
  );

  // Overlay gradient for depth
  static const LinearGradient overlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x00000000), // Transparent
      Color(0x1A000000), // Subtle dark overlay
    ],
  );
}
