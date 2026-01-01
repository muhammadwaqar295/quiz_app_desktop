import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Unified Design System for Quiz App - Premium Dark Luxury
/// All screens must follow these colors, typography, and spacing rules

class AppDesign {
  // ============ COLORS - Premium Dark Luxury ============
  static const Color bgPrimary = Color(0xFF0F1419); // Deep Charcoal
  static const Color bgSecondary = Color(0xFF1A1F2E); // Dark Navy Surface
  static const Color accentTeal = Color(0xFF14B8A6); // Muted Teal
  static const Color accentGold = Color(0xFFD4AF37); // Premium Gold
  static const Color accentBlue = Color(0xFF1E3A8A); // Deep Royal Blue
  static const Color accentGreen = Color(0xFF10B981); // Emerald Green
  static const Color textHeading = Color(0xFFEAEAEA); // Off-white for headings
  static const Color textGrey = Color(0xFFB0B0B0); // Light gray for body
  static const Color textMuted = Color(0xFF8B8B8B); // Muted gray
  
  // Deprecated names for backward compatibility
  static const Color accentCyan = accentTeal;
  static const Color accentPurple = accentBlue;
  static const Color accentAmber = accentGold;
  static const Color textWhite = textHeading;

  // ============ TYPOGRAPHY ============
  // Heading 1 - Large titles (28px)
  static TextStyle heading1 = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: textHeading,
    height: 1.2,
  );

  // Heading 2 - Section titles (20px)
  static TextStyle heading2 = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: textHeading,
    letterSpacing: 0.2,
  );

  // Heading 3 - Smaller titles (16px)
  static TextStyle heading3 = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: textHeading,
  );

  // Body Large (16px)
  static TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textGrey,
  );

  // Body Regular (14px)
  static TextStyle bodyRegular = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: textGrey,
  );

  // Body Small (12px)
  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  // Label (11px)
  static TextStyle label = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: textHeading,
  );

  // Caption (10px)
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: textMuted,
  );

  // ============ SPACING ============
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 12;
  static const double spacingLg = 16;
  static const double spacingXl = 20;
  static const double spacingXxl = 28;

  // ============ BORDER RADIUS ============
  static const double radiusSm = 8;
  static const double radiusMd = 10;
  static const double radiusLg = 14;
  static const double radiusXl = 16;

  // ============ SHADOWS ============
  // ============ SHADOWS - Soft & Realistic ============
  static List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 8,
      offset: const Offset(0, 2),
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 12,
      offset: const Offset(0, 4),
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> shadowLg = [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 16,
      offset: const Offset(0, 8),
      spreadRadius: 0,
    ),
  ];

  // ============ BUTTON STYLES - Premium Accents ============
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: accentBlue,
    foregroundColor: textHeading,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    elevation: 0,
  );

  static ButtonStyle secondaryButtonStyle = OutlinedButton.styleFrom(
    foregroundColor: accentTeal,
    side: const BorderSide(color: accentTeal, width: 1.5),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  );

  // ============ GRADIENTS - Premium Dark Luxury ============
  static const LinearGradient tealGradient = LinearGradient(
    colors: [Color(0xFF14B8A6), Color(0xFF0D9488)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient tealGlowGradient = LinearGradient(
    colors: [
      const Color(0xFF14B8A6).withOpacity(0.15),
      const Color(0xFF0D9488).withOpacity(0.08),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFA0860F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient goldGlowGradient = LinearGradient(
    colors: [
      const Color(0xFFD4AF37).withOpacity(0.15),
      const Color(0xFFA0860F).withOpacity(0.08),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Deprecated - for backward compatibility
  static const LinearGradient cyanGradient = tealGradient;
  static LinearGradient cyanGlowGradient = tealGlowGradient;

  // ============ CARD STYLES - Glassmorphism ============
  static BoxDecoration cardDecoration({
    Color? borderColor,
    Color? backgroundColor,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          (backgroundColor ?? bgSecondary).withOpacity(0.85),
          (backgroundColor ?? bgSecondary).withOpacity(0.65),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(radiusLg),
      border: Border.all(
        color: borderColor ?? accentTeal.withOpacity(0.15),
        width: 1,
      ),
      boxShadow: shadowSm,
    );
  }

  // ============ INPUT DECORATION ============
  static InputDecoration inputDecoration({String? label, String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: bodySmall,
      hintStyle: bodySmall,
      filled: true,
      fillColor: bgSecondary.withOpacity(0.5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: BorderSide(color: accentTeal.withOpacity(0.3), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: BorderSide(color: accentTeal.withOpacity(0.3), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: accentTeal, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  // ============ HELPER METHODS ============
  static BoxShadow getColorShadow(Color color, {double opacity = 0.1}) {
    return BoxShadow(
      color: color.withOpacity(opacity),
      blurRadius: 12,
      offset: const Offset(0, 4),
    );
  }

  static LinearGradient getColorGradient(
    Color color, {
    double maxOpacity = 0.15,
  }) {
    return LinearGradient(
      colors: [
        color.withOpacity(maxOpacity),
        color.withOpacity(maxOpacity * 0.4),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}
