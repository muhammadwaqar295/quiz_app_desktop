# Premium Dark Luxury Color Palette

## Color System Overview

Your app now uses a sophisticated dark luxury theme optimized for fintech and SaaS applications.

---

## Primary Colors

### Background Colors
```
Deep Charcoal (#0F1419)
- Main application background
- Used in: AppColors.background, bgPrimary
- Opacity: 100%
- Used in scaffold, screens, primary containers

Dark Navy Surface (#1A1F2E)
- Card backgrounds, secondary surfaces
- Used in: AppColors.surface, bgSecondary
- Opacity: 100% (can be reduced for glassmorphism)
- Creates visual depth and hierarchy

Surface Light (#242D3D)
- Slightly elevated surfaces
- Used in: AppColors.surfaceLight
- Opacity: typically 50-85%
- Input fields, nested containers

Surface Hover (#2D3748)
- Interactive element hover states
- Used in: AppColors.surfaceHover
- Opacity: 100%
- Interactive feedback
```

---

## Text Colors

### Heading Text
```
Off-White (#EAEAEA)
- Color: AppColors.headingText
- Font Sizes: 20px-32px
- Font Weights: w600-w800
- Line Height: 1.2-1.3
- Used in: H1, H2, H3 titles, section headings
- Perfect contrast (WCAG AAA) on dark backgrounds
```

### Body Text
```
Light Gray (#B0B0B0)
- Color: AppColors.bodyText
- Font Sizes: 14px-16px
- Font Weights: w400-w500
- Line Height: 1.5
- Used in: Body paragraphs, descriptions, main content
- Excellent readability, professional look
```

### Secondary Text
```
Muted Gray (#8B8B8B)
- Color: AppColors.secondaryText
- Font Sizes: 10px-12px
- Font Weights: w400-w600
- Line Height: 1.4-1.5
- Used in: Captions, hints, disabled text, metadata
- Supporting information, less emphasis
```

### Disabled Text
```
Dark Gray (#5A5A5A)
- Color: AppColors.disabledText
- Used in: Disabled buttons, inactive elements
- Low contrast indicates unavailability
```

---

## Accent Colors

### Primary Accent - Royal Blue
```
Deep Royal Blue (#1E3A8A)
- Color: AppColors.primary, accentBlue
- Used in:
  - Primary action buttons
  - Primary form focus states
  - Main interactive elements
  - App bar icons (sometimes teal)
- Gradient: Deep → Medium Royal Blue (#2563EB)
- Shadow: Subtle blue tint at 30% opacity
```

### Secondary Accent - Muted Teal
```
Muted Teal (#14B8A6)
- Color: AppColors.accentTeal, AppDesign.accentTeal
- Used in:
  - Secondary action buttons
  - Text buttons
  - Icon colors
  - Input field focus states
  - Card borders (subtle accent)
- Gradient: Muted → Light Teal (#2DD4BF)
- Shadow: Subtle teal tint at 25% opacity
- Alternative name: AppDesign.accentCyan (for backward compatibility)
```

### Highlight Accent - Premium Gold
```
Premium Gold (#D4AF37)
- Color: AppColors.accent, accentGold
- Used ONLY for:
  - Score displays
  - Ranking badges (1st place)
  - Achievement highlights
  - Premium feature indicators
- NOT used for regular buttons (maintain premium aesthetic)
- Gradient: Gold → Light Gold (#E5C158)
- Shadow: Gold tint at 35% opacity
- Complementary color: Dark Gold (#A0860F)
```

---

## Semantic Colors (Unchanged)

```
Success: Emerald Green (#10B981)
- For positive actions, confirmations
- High contrast on dark background

Error/Alert: Bright Red (#EF4444)
- For errors, warnings, destructive actions
- Attention-grabbing without neon

Warning: Warm Amber (#F59E0B)
- For cautions, pending states
- Warm, professional tone

Info: Bright Blue (#3B82F6)
- For informational messages
- Clear, professional indicator
```

---

## Leaderboard & Ranking Colors

```
1st Place (Gold): #D4AF37
- Premium gold for top achiever

2nd Place (Silver): #C0C0C0
- Neutral silver for second place

3rd Place (Bronze): #CD7F32
- Warm bronze for third place
```

---

## Border & Divider Colors

### Main Border
```
Subtle Dark (#3A4451)
- Color: AppColors.border
- Used in: Card borders, input borders, dividers
- Opacity: 15-30% (creates subtle separation)
- Width: 1px (refined, not heavy)
```

### Divider
```
Darker Divider (#2A3240)
- Color: AppColors.divider
- Used in: Horizontal separators, list dividers
- More muted than borders
```

### Border Accent
```
Blue-Tinted Border (#4A6FA5)
- Color: AppColors.borderAccent
- Used in: Accent card borders, highlight separators
- Subtle royal blue tint
```

---

## Shadow System

### Small Shadow
```
Blur: 6px
Offset: 0px, 2px
Opacity: 14% black
Spread: 0px
Used in: Small cards, subtle depth
```

### Medium Shadow
```
Blur: 12px
Offset: 0px, 4px
Opacity: 19% black
Spread: 0px
Used in: Standard cards, buttons, interactive elements
```

### Large Shadow
```
Blur: 20px
Offset: 0px, 8px
Opacity: 26% black
Spread: 0px
Used in: Modals, floating elements, emphasis
```

### Accent Shadows

#### Gold Shadow
```
Blur: 12px
Offset: 0px, 4px
Color: #D4AF37 at 38% opacity
Spread: 0px
Used in: Gold accent highlights
```

#### Teal Shadow
```
Blur: 12px
Offset: 0px, 4px
Color: #14B8A6 at 29% opacity
Spread: 0px
Used in: Teal accent highlights
```

---

## Gradient System

### Button Gradients

#### Primary Button Gradient
```
Start: #1E3A8A (Deep Royal Blue)
End: #2563EB (Medium Royal Blue)
Direction: Top-Left → Bottom-Right
Used in: Primary action buttons
Effect: Subtle depth without glow
```

#### Secondary Button Gradient
```
Start: #14B8A6 (Muted Teal)
End: #2DD4BF (Light Teal)
Direction: Top-Left → Bottom-Right
Used in: Secondary buttons, alt-actions
Effect: Soft, inviting transition
```

#### Accent Button Gradient (Gold)
```
Start: #D4AF37 (Gold)
End: #E5C158 (Light Gold)
Direction: Top-Left → Bottom-Right
Used in: Premium/highlight buttons
Effect: Elegant, subtle shine
```

### Card Gradients (Glassmorphism)

#### Standard Card Gradient
```
Start: #1A1F2E at 85% opacity
End: #242D3D at 65% opacity
Direction: Top-Left → Bottom-Right
Effect: Creates subtle depth without heaviness
```

#### Accent Card Gradient
```
Start: #1A1F2E (Base)
End: #1F2E3E (Teal tint)
Direction: Top-Left → Bottom-Right
Effect: Subtle teal undertone, refined
```

### Gold Glow Gradient
```
Start: #D4AF37 (Gold)
End: #A0860F (Dark Gold)
Direction: Top-Left → Bottom-Right
Used in: Premium/ranking highlights
Effect: Luxurious accent
```

### Background Gradients

#### Main App Gradient
```
Start: #0F1419 (Deep Charcoal)
End: #141B26 (Slightly lighter)
Direction: Top-Left → Bottom-Right
Effect: Subtle depth at screen level
```

#### Overlay Gradient
```
Start: Transparent
End: #000000 at 10% opacity
Direction: Top → Bottom
Effect: Darkens toward bottom for depth
```

---

## Color Harmony

### Primary Pairing
Deep Charcoal (#0F1419) + Muted Teal (#14B8A6)
- Professional, tech-forward
- High contrast for readability
- Modern fintech aesthetic

### Premium Pairing
Dark Navy (#1A1F2E) + Premium Gold (#D4AF37)
- Luxury, high-end
- Used sparingly for highlights
- Sophisticated feel

### Professional Pairing
Off-White Text (#EAEAEA) + Deep Royal Blue (#1E3A8A)
- Clear, professional
- Maximum hierarchy
- SaaS dashboard feel

---

## Implementation Tips

### DO ✅
- Use teal for secondary interactions
- Use gold for rankings and achievements only
- Use off-white for all headings
- Use light gray for body text
- Use muted gray for captions
- Apply soft shadows (not heavy)
- Use subtle borders at 15-30% opacity

### DON'T ❌
- Don't use bright neon colors
- Don't use pure white text
- Don't use pure black backgrounds
- Don't use heavy shadows
- Don't use gold for regular buttons
- Don't use harsh color contrast
- Don't forget about opacity values

---

## Color Codes Quick Reference

```dart
// Backgrounds
#0F1419 - Deep Charcoal (bgPrimary)
#1A1F2E - Dark Navy (bgSecondary, surface)
#242D3D - Surface Light
#2D3748 - Surface Hover

// Text
#EAEAEA - Off-white (headingText)
#B0B0B0 - Light Gray (bodyText)
#8B8B8B - Muted Gray (secondaryText)
#5A5A5A - Dark Gray (disabledText)

// Accents
#1E3A8A - Royal Blue (primary)
#14B8A6 - Muted Teal (accentTeal)
#D4AF37 - Premium Gold (accent)

// Borders
#3A4451 - Border
#2A3240 - Divider
#4A6FA5 - Border Accent

// Semantic
#10B981 - Success
#EF4444 - Error
#F59E0B - Warning
#3B82F6 - Info

// Ranking
#D4AF37 - Gold (1st)
#C0C0C0 - Silver (2nd)
#CD7F32 - Bronze (3rd)
```

---

This color system is carefully curated to deliver a **premium, luxury, high-end** aesthetic suitable for fintech and enterprise SaaS applications. Every color choice supports the overall theme of sophistication and professionalism.
