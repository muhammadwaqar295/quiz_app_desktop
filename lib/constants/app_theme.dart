import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Centralized Theme Configuration for QuizMaster
/// All styling is defined here to maintain consistency across the entire app
class AppTheme {
  // Spacing constants
  static const double spacingXs = 4.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 12.0;
  static const double spacingLarge = 16.0;
  static const double spacingXL = 24.0;
  static const double spacingXXL = 32.0;

  // Border radius constants
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 24.0;

  // ============ SOFT & REALISTIC SHADOW DEFINITIONS ============
  static const BoxShadow shadowSmall = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 6,
    offset: Offset(0, 2),
    spreadRadius: 0,
  );

  static const BoxShadow shadowMedium = BoxShadow(
    color: Color(0x1F000000),
    blurRadius: 12,
    offset: Offset(0, 4),
    spreadRadius: 0,
  );

  static const BoxShadow shadowLarge = BoxShadow(
    color: Color(0x2A000000),
    blurRadius: 20,
    offset: Offset(0, 8),
    spreadRadius: 0,
  );

  // Gold accent shadow
  static const BoxShadow shadowGold = BoxShadow(
    color: Color(0x3DD4AF37),
    blurRadius: 12,
    offset: Offset(0, 4),
    spreadRadius: 0,
  );

  // Teal accent shadow
  static const BoxShadow shadowTeal = BoxShadow(
    color: Color(0x2D14B8A6),
    blurRadius: 12,
    offset: Offset(0, 4),
    spreadRadius: 0,
  );

  static const List<BoxShadow> shadowsSmall = [shadowSmall];
  static const List<BoxShadow> shadowsMedium = [shadowMedium];
  static const List<BoxShadow> shadowsLarge = [shadowLarge];

  /// Build the main ThemeData for the application
  static ThemeData buildTheme() {
    return ThemeData(
      useMaterial3: true,

      // Color scheme - Dark Luxury
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accentTeal,
        surface: AppColors.surface,
        background: AppColors.background,
        error: AppColors.error,
      ),

      // Scaffold background - Premium Dark
      scaffoldBackgroundColor: AppColors.background,

      // Text theme with premium hierarchy
      textTheme: _buildTextTheme(),

      // Input decoration theme
      inputDecorationTheme: _buildInputDecorationTheme(),

      // Elevated button theme with gradients
      elevatedButtonTheme: _buildElevatedButtonTheme(),

      // Outlined button theme
      outlinedButtonTheme: _buildOutlinedButtonTheme(),

      // Text button theme
      textButtonTheme: _buildTextButtonTheme(),

      // Card theme with glassmorphism
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          side: BorderSide(color: AppColors.border.withOpacity(0.3), width: 1),
        ),
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withOpacity(0.3),
      ),

      // App bar theme - Dark Luxury
      appBarTheme: AppBarThemeData(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.headingText,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.headingText,
        ),
        iconTheme: const IconThemeData(color: AppColors.accentTeal),
      ),

      // Divider theme
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: spacingLarge,
      ),

      // Dialog theme - Dark Luxury with glassmorphism
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          side: BorderSide(color: AppColors.border.withOpacity(0.3), width: 1),
        ),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.headingText,
        ),
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          color: AppColors.bodyText,
        ),
      ),

      // Snackbar theme - Dark Luxury
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surface,
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          color: AppColors.headingText,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          side: BorderSide(color: AppColors.border.withOpacity(0.3), width: 1),
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 8,
      ),
    );
  }

  /// Build text theme with professional hierarchy
  static TextTheme _buildTextTheme() {
    return GoogleFonts.interTextTheme().copyWith(
      // Display sizes - For large headings
      displayLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.headingText,
        height: 1.2,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.headingText,
        height: 1.2,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.headingText,
        height: 1.3,
      ),

      // Headline sizes
      headlineLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.headingText,
        height: 1.3,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.headingText,
        height: 1.4,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.headingText,
        height: 1.4,
      ),

      // Title sizes
      titleLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.headingText,
        height: 1.5,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.headingText,
        height: 1.5,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.bodyText,
        height: 1.5,
      ),

      // Body text
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.bodyText,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.bodyText,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryText,
        height: 1.4,
      ),

      // Label text
      labelLarge: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.headingText,
        height: 1.5,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: AppColors.bodyText,
        height: 1.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: AppColors.secondaryText,
        height: 1.4,
      ),
    );
  }

  /// Build input decoration theme - Dark Luxury
  static InputDecorationTheme _buildInputDecorationTheme() {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLight.withOpacity(0.5),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: spacingLarge,
        vertical: spacingMedium,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusSmall),
        borderSide: BorderSide(color: AppColors.border.withOpacity(0.3), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusSmall),
        borderSide: BorderSide(color: AppColors.border.withOpacity(0.3), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusSmall),
        borderSide: const BorderSide(color: AppColors.accentTeal, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusSmall),
        borderSide: const BorderSide(color: AppColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusSmall),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.bodyText,
      ),
      hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.secondaryText),
      prefixIconColor: AppColors.accentTeal,
      suffixIconColor: AppColors.secondaryText,
      errorStyle: GoogleFonts.inter(fontSize: 12, color: AppColors.error),
    );
  }

  /// Build elevated button theme with soft gradients
  static ElevatedButtonThemeData _buildElevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.headingText,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingXL,
          vertical: spacingMedium,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
        ),
        elevation: 0,
        shadowColor: AppColors.primary.withOpacity(0.3),
        textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// Build outlined button theme - Elegant borders
  static OutlinedButtonThemeData _buildOutlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.accentTeal,
        side: const BorderSide(color: AppColors.accentTeal, width: 1.5),
        padding: const EdgeInsets.symmetric(
          horizontal: spacingXL,
          vertical: spacingMedium,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
        ),
        textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// Build text button theme - Subtle accent
  static TextButtonThemeData _buildTextButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accentTeal,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingLarge,
          vertical: spacingSmall,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
        ),
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}
