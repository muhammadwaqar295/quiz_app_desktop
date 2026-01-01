# Design System Migration Guide

## Overview
All screens must be updated to use the unified design system defined in `lib/constants/design_system.dart` (AppDesign class).

## Color Palette Reference
```dart
AppDesign.bgPrimary      = #0A0E14  (Main background)
AppDesign.bgSecondary    = #1A2332  (Cards, nav background)
AppDesign.accentCyan     = #06B6D4  (Primary accent)
AppDesign.accentPurple   = #8B5CF6  (Secondary accent)
AppDesign.accentGreen    = #10B981  (Success accent)
AppDesign.accentAmber    = #F59E0B  (Warning accent)
AppDesign.textWhite      = #FFFFFF  (Primary text)
AppDesign.textGrey       = #B0B0B0  (Secondary text)
AppDesign.textMuted      = #808080  (Muted text)
```

## Typography Reference
```dart
AppDesign.heading1       = 28px, w800
AppDesign.heading2       = 20px, w700
AppDesign.heading3       = 16px, w700
AppDesign.bodyLarge      = 16px, w500
AppDesign.bodyRegular    = 14px, w500
AppDesign.bodySmall      = 12px, w400
AppDesign.label          = 11px, w600
AppDesign.caption        = 10px, w500
```

## Spacing Reference
```dart
AppDesign.spacingXs      = 4px
AppDesign.spacingSm      = 8px
AppDesign.spacingMd      = 12px
AppDesign.spacingLg      = 16px
AppDesign.spacingXl      = 20px
AppDesign.spacingXxl     = 28px
```

## Border Radius Reference
```dart
AppDesign.radiusSm       = 8px
AppDesign.radiusMd       = 10px
AppDesign.radiusLg       = 14px
AppDesign.radiusXl       = 16px
```

## How to Use in Screens

### 1. Import the design system
```dart
import '../constants/design_system.dart';
```

### 2. Replace colors
Replace old:     Use new:
- AppColors.background → AppDesign.bgPrimary
- AppColors.primary → AppDesign.accentCyan
- AppColors.greyText → AppDesign.textGrey

### 3. Replace typography
Replace:
- Theme.of(context).textTheme.* → AppDesign.heading1, heading2, etc.

### 4. Replace spacing
Use AppDesign.spacing* constants instead of hardcoded values

### 5. Replace border radius
Use AppDesign.radius* instead of hardcoded BorderRadius.circular()

### 6. Use helper decorations
```dart
// For card styling
BoxDecoration decoration = AppDesign.cardDecoration(
  borderColor: AppDesign.accentCyan.withOpacity(0.3),
);

// For colored shadows
List<BoxShadow> shadows = [
  AppDesign.getColorShadow(AppDesign.accentCyan),
];

// For color gradients
LinearGradient gradient = AppDesign.getColorGradient(
  AppDesign.accentCyan,
);
```

## Screens to Update (Priority Order)
1. login_screen.dart - HIGH (Auth flow)
2. signup_screen.dart - HIGH (Auth flow)
3. quiz_screen.dart - HIGH (Core feature)
4. result_screen.dart - HIGH (Core feature)
5. profile_screen.dart - MEDIUM
6. leaderboard_screen.dart - MEDIUM
7. splash_screen.dart - LOW

## Implementation Rules
- Do NOT change layout structure
- Do NOT add new colors
- Do NOT change font families (must remain Inter)
- Only update styling to match design system
- Keep functionality exactly the same
- Test responsiveness after changes
