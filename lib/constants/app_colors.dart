import 'package:flutter/material.dart';

/// Application color constants - Premium Dark Luxury Theme
class AppColors {
  // ============ PRIMARY COLORS - Premium Dark Luxury ============
  static const Color primary = Color(0xFF1E3A8A); // Deep Royal Blue (primary accents)
  static const Color accent = Color(0xFFD4AF37); // Refined Gold (highlights only)
  static const Color accentTeal = Color(0xFF14B8A6); // Muted Teal (secondary accents)

  // ============ BACKGROUND COLORS - Dark Luxury ============
  static const Color background = Color(0xFF0F1419); // Deep Charcoal (main bg)
  static const Color surface = Color(0xFF1A1F2E); // Dark Navy Surface (cards)
  static const Color surfaceLight = Color(0xFF242D3D); // Slightly lighter surface
  static const Color surfaceHover = Color(0xFF2D3748); // Hover state surface

  // ============ TEXT COLORS - Premium Hierarchy ============
  static const Color headingText = Color(0xFFEAEAEA); // Off-white for headings
  static const Color bodyText = Color(0xFFB0B0B0); // Light gray for body
  static const Color secondaryText = Color(0xFF8B8B8B); // Muted gray
  static const Color disabledText = Color(0xFF5A5A5A); // Disabled gray

  // Alias for backward compatibility
  static const Color darkText = Color(0xFFEAEAEA);
  static const Color mediumText = Color(0xFFB0B0B0);
  static const Color greyText = Color(0xFF8B8B8B);
  static const Color lightText = Color(0xFF5A5A5A);

  // ============ BORDER & DIVIDER - Subtle ============
  static const Color border = Color(0xFF3A4451); // Subtle dark border
  static const Color divider = Color(0xFF2A3240); // Darker divider
  static const Color borderAccent = Color(0xFF4A6FA5); // Accent border (royal blue tint)

  // ============ SEMANTIC COLORS ============
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color error = Color(0xFFEF4444); // Warning Red
  static const Color warning = Color(0xFFF59E0B); // Warm Amber
  static const Color info = Color(0xFF3B82F6); // Bright Info Blue

  // ============ LEADERBOARD & RANKING COLORS ============
  static const Color gold = Color(0xFFD4AF37); // Premium Gold (1st place)
  static const Color silver = Color(0xFFC0C0C0); // Silver (2nd place)
  static const Color bronze = Color(0xFFCD7F32); // Bronze (3rd place)

  // ============ DEPRECATED - Kept for backward compatibility ============
  static const Color secondary = Color(0xFF14B8A6);
  static const Color tertiary = Color(0xFF1E3A8A);
  static const Color white = Color(0xFFEAEAEA);
  static const Color lightGrey = Color(0xFFB0B0B0);
  static const Color veryLightGrey = Color(0xFF3A4451);
}
