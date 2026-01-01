# Design System Quick Reference

## Import
```dart
import '../constants/design_system.dart';
```

## Colors
```
AppDesign.bgPrimary      #0A0E14  Background
AppDesign.bgSecondary    #1A2332  Cards & Nav
AppDesign.accentCyan     #06B6D4  Primary accent
AppDesign.accentPurple   #8B5CF6  Secondary
AppDesign.accentGreen    #10B981  Success
AppDesign.accentAmber    #F59E0B  Warning
AppDesign.textWhite      #FFFFFF  Primary text
AppDesign.textGrey       #B0B0B0  Secondary text
AppDesign.textMuted      #808080  Muted text
```

## Typography
```
AppDesign.heading1       28px, bold        (Page titles)
AppDesign.heading2       20px, bold        (Section titles)
AppDesign.heading3       16px, bold        (Subsections)
AppDesign.bodyLarge      16px, medium      (Large body text)
AppDesign.bodyRegular    14px, medium      (Regular body text)
AppDesign.bodySmall      12px, regular     (Small body text)
AppDesign.label          11px, semi-bold   (Labels & buttons)
AppDesign.caption        10px, medium      (Captions)
```

## Spacing
```
AppDesign.spacingXs      4px      Extra small
AppDesign.spacingSm      8px      Small
AppDesign.spacingMd      12px     Medium
AppDesign.spacingLg      16px     Large
AppDesign.spacingXl      20px     Extra large
AppDesign.spacingXxl     28px     2X large
```

## Border Radius
```
AppDesign.radiusSm       8px      Small (inputs)
AppDesign.radiusMd       10px     Medium (buttons)
AppDesign.radiusLg       14px     Large (cards)
AppDesign.radiusXl       16px     Extra large (containers)
```

## Shadows
```
AppDesign.shadowSm       Light shadow
AppDesign.shadowMd       Medium shadow
AppDesign.shadowLg       Heavy shadow
```

## Common Patterns

### Screen Background
```dart
Scaffold(
  backgroundColor: AppDesign.bgPrimary,
  body: // content
)
```

### Card with Border
```dart
Container(
  decoration: AppDesign.cardDecoration(),
  padding: const EdgeInsets.all(AppDesign.spacingMd),
  child: child,
)
```

### Primary Button
```dart
ElevatedButton(
  style: AppDesign.primaryButtonStyle,
  onPressed: onPressed,
  child: Text('Button', style: AppDesign.label),
)
```

### Text Field
```dart
TextField(
  decoration: AppDesign.inputDecoration(
    label: 'Label',
    hint: 'Hint text',
  ),
  style: AppDesign.bodyRegular,
)
```

### Section Title
```dart
Text(
  'Section Title',
  style: AppDesign.heading2,
)
```

### Body Text
```dart
Text(
  'Body text content here',
  style: AppDesign.bodyRegular.copyWith(
    color: AppDesign.textGrey,
  ),
)
```

### Colored Card with Icon
```dart
Container(
  decoration: BoxDecoration(
    gradient: AppDesign.getColorGradient(AppDesign.accentCyan),
    borderRadius: BorderRadius.circular(AppDesign.radiusLg),
    border: Border.all(
      color: AppDesign.accentCyan.withOpacity(0.3),
    ),
    boxShadow: [AppDesign.getColorShadow(AppDesign.accentCyan)],
  ),
  padding: const EdgeInsets.all(AppDesign.spacingMd),
  child: Icon(icon, color: AppDesign.accentCyan),
)
```

## Do's & Don'ts

### ✅ DO
- Use AppDesign constants for all styling
- Keep colors limited to AppDesign palette
- Use GoogleFonts.inter for all text
- Use spacing constants consistently
- Copy styles from HomeScreen as reference

### ❌ DON'T
- Use hardcoded colors (#123456)
- Use hardcoded spacing values (const EdgeInsets.all(16))
- Use other font families (stick to Inter)
- Use Theme.of(context).textTheme
- Create custom card styling (use AppDesign.cardDecoration())
- Mix padding units

## HomeScreen Reference
The HomeScreen is the design gold standard. If unsure:
1. Check how it's done in HomeScreen
2. Apply the same pattern to your screen
3. Use the same spacing, colors, and shadows

## Need Help?
- Check DESIGN_SYSTEM_MIGRATION.md for detailed guide
- Look at login_screen.dart and signup_screen.dart for examples
- Reference design_system.dart for all available tokens
