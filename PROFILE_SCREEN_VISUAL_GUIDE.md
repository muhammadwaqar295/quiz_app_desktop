# Profile Screen - Visual Design Guide

## Screen Layout Structure

```
┌─────────────────────────────────────────────────────────────────┐
│  ← Profile                                      [Logout Button]  │  AppBar
└─────────────────────────────────────────────────────────────────┘

┌───────────────────────────────────────────────────────────────────┐
│                                                                   │
│                      ◯ Avatar Gradient                            │
│                      (Teal - 100x100px)                           │
│                                                                   │
│                    John Doe (Off-white)                           │
│              📧 john@example.com (Light Gray)                     │
│                                                                   │  Profile
│  ┌─────────────────────────────────────────────────────────────┐ │  Header
│  │  Glasmorphic Container with Soft Shadow                     │ │  Section
│  │  ├─────────────────────────────────────────────────────────┤ │
│  │  │ Gradient + Border + Shadow                              │ │
│  └─────────────────────────────────────────────────────────────┘ │
│                                                                   │
└───────────────────────────────────────────────────────────────────┘

Statistics Section:

DESKTOP (3-column):
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│ 📊 Quizzes  │  │ ⭐ Best     │  │ 📈 Average  │
│    [Icon]   │  │    [Icon]   │  │    [Icon]   │
│      42     │  │      95     │  │    78.5     │
└─────────────┘  └─────────────┘  └─────────────┘
(All with glassmorphic styling, soft shadows)

MOBILE (1-column):
┌──────────────────────────┐
│ 📊 Quizzes      [Icon]   │
│        42                │
├──────────────────────────┤
│ ⭐ Best Score   [Icon]   │
│        95                │
├──────────────────────────┤
│ 📈 Average      [Icon]   │
│       78.5               │
└──────────────────────────┘

Profile Details Section:

┌────────────────────────────────────────────┐
│ 📅 Member Since         Account Created    │  Each row has
├────────────────────────────────────────────┤  icon + label
│ 🎓 Skill Level          Intermediate       │  + value pattern
├────────────────────────────────────────────┤
│ ✅ Joined Quizzes       42                 │
└────────────────────────────────────────────┘

Achievements Section:

Achievements [4/6] ← Counter badge (Gold)

┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐
│ 🔥  │ │ ⭐  │ │ 🔓  │ │ 📈  │ │ ✓  │ │ 🏆 │
│ Hot │ │Star │ │Perf │ │Impr │ │Exp │ │Mstr│
└─────┘ └─────┘ └─────┘ └─────┘ └─────┘ └─────┘
 Gold    Gold    Locked  Locked  Gold    Gold
(Unlocked: Gold gradient, Bold text, Shadow)
(Locked: Gray gradient, Muted text)

Quick Actions Section:

DESKTOP (3-column):
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│     ✏️          │  │     ⚙️          │  │     ❓          │
│  Edit Profile   │  │    Settings     │  │ Help & Support  │
└─────────────────┘  └─────────────────┘  └─────────────────┘

MOBILE (stacked):
┌──────────────────────────┐
│       ✏️ Edit Profile     │
├──────────────────────────┤
│       ⚙️ Settings        │
├──────────────────────────┤
│    ❓ Help & Support     │
└──────────────────────────┘

Latest Quiz Result Section:

┌──────────────────────────────────────────┐
│ Quiz Title (Heading)                 88% │
│ 🕐 2 hours ago                   22/25 pts│
├──────────────────────────────────────────┤
│ ████████████████████░░░░░░░░░░░░░░░░     │
│ Progress bar (Color-coded by score)      │
└──────────────────────────────────────────┘
```

## Color Coding by Score

```
Score ≥ 90% → Green (#10B981)  ✅ Excellent
Score 70-89% → Teal (#14B8A6)  ✓ Good
Score < 70% → Amber (#F59E0B)  ⚠️ Needs improvement
```

## Component Color Palette

### Primary Colors
```
Deep Charcoal (#0F1419) ███████ - Main background
Dark Navy (#1A1F2E)     ███████ - Card/Surface background
Off-white (#EAEAEA)     ███████ - Headings
Light Gray (#B0B0B0)    ███████ - Body text
```

### Accent Colors
```
Muted Teal (#14B8A6)    ███████ - Secondary actions, icons
Royal Blue (#1E3A8A)    ███████ - Primary actions
Premium Gold (#D4AF37)  ███████ - Achievements, highlights
```

### Semantic Colors
```
Success Green (#10B981) ███████ - Good performance
Error Red (#EF4444)     ███████ - Logout, destructive
Warning Amber (#F59E0B) ███████ - Lower scores
Info Blue (#3B82F6)     ███████ - Informational
```

## Spacing & Sizing Guide

```
Padding/Margins:
  spacingSmall (8px)   - Small gaps between inline elements
  spacingMedium (12px) - Standard gaps between elements
  spacingLarge (16px)  - Content padding inside containers
  spacingXL (24px)     - Section spacing
  spacingXXL (32px)    - Large separation

Border Radius:
  radiusSmall (8px)    - Small buttons, icons
  radiusMedium (12px)  - Cards, containers
  radiusLarge (16px)   - Large containers, headers

Icon Sizes:
  Small icons: 14-16px - Inline indicators
  Medium icons: 18-20px - Row elements
  Large icons: 24-28px - Achievement badges
  Avatar: 100x100px - User profile

Box Shadows:
  shadowSmall (6px blur)   - Cards, containers
  shadowMedium (12px blur) - Interactive elements
  shadowLarge (20px blur)  - Floating elements
```

## Interactive States

### Button Interaction (Edit Profile, Settings, etc.)

Default State:
```
┌─────────────────┐
│     ✏️          │ (Glassmorphic)
│  Edit Profile   │ (Soft shadow)
└─────────────────┘
```

Hover State (Desktop):
```
┌─────────────────┐
│     ✏️          │ (Slightly elevated)
│  Edit Profile   │ (More visible shadow)
└─────────────────┘
```

Pressed State:
```
┌─────────────────┐
│     ✏️          │ (Slight visual change)
│  Edit Profile   │ (Feedback from gesture)
└─────────────────┘
```

### Achievement Badge States

Unlocked:
```
┌─────┐
│ 🌟  │ (Gold gradient)
│Star │ (Bold white text)
└─────┘ (Medium shadow)
```

Locked:
```
┌─────┐
│ 🔒  │ (Gray gradient)
│Lock │ (Muted gray text)
└─────┘ (No shadow)
```

Tapped:
```
Snackbar appears:
┌─────────────────────────────────────┐
│  ✓ Star unlocked! → Dismiss         │
└─────────────────────────────────────┘
```

## Responsive Breakpoints

```
Mobile (< 768px):
  ├─ Single column layouts
  ├─ Full-width cards
  ├─ Stacked buttons
  ├─ 3-column achievement grid
  └─ Optimized touch targets

Tablet (768px - 1024px):
  ├─ Flexible layouts
  ├─ Partial multi-column
  └─ Adaptive spacing

Desktop (> 1024px):
  ├─ Multi-column layouts
  ├─ Max width: 900px (centered)
  ├─ 6-column achievement grid
  └─ Side-by-side components
```

## Typography Scale

```
Display (32px) - Off-white, Bold
  → Used for largest headings

Headline Large (22px) - Off-white, w700
  → Used for profile name

Title Large (16px) - Off-white, w600
  → Used for section headers

Body Large (16px) - Light gray, normal
  → Used for main content

Body Medium (14px) - Light gray, normal
  → Used for secondary content

Body Small (12px) - Muted gray, normal
  → Used for captions

Label Large (12px) - Off-white, w600
  → Used for button labels

Label Small (10px) - Muted gray, w500
  → Used for small text
```

## Glassmorphism Effects

All cards use this pattern:

```dart
BoxDecoration(
  gradient: LinearGradient(
    colors: [
      Color(0xFF1A1F2E).withOpacity(0.85), // 85% opacity
      Color(0xFF242D3D).withOpacity(0.65), // 65% opacity
    ],
  ),
  borderRadius: BorderRadius.circular(12), // Smooth corners
  border: Border.all(
    color: Colors.white.withOpacity(0.15), // Subtle border
  ),
  boxShadow: [...], // Soft shadow
)
```

Result: Premium, subtle, layered appearance ✨

## Animation & Transitions

- Snackbars: Slide up from bottom
- Navigation: Standard Flutter transitions
- Gestures: Instant feedback through container styling
- Loading: Spinning teal indicator
- No heavy animations - keeping UI responsive

## Accessibility Features

✅ WCAG AAA Text Contrast (off-white on dark backgrounds)
✅ WCAG AA Text Contrast (light gray on dark backgrounds)
✅ 48px minimum touch target areas
✅ Clear icon meanings
✅ Semantic HTML structure (widget hierarchy)
✅ Readable font sizes (minimum 10px)
✅ Color not sole differentiator (icons + colors)

## Component Examples

### Stat Card Example
```
┌──────────────────────────────────────┐
│ 📊 Total Quizzes                     │  ← Icon + Label row
├──────────────────────────────────────┤
│                                      │
│              42                      │  ← Large value (Teal)
│                                      │
└──────────────────────────────────────┘
```

### Detail Row Example
```
┌──────────────────────────────────────────┐
│ 📅 [Colored box]                         │
│    Member Since          Account Created │  ← Icon + Label + Value
└──────────────────────────────────────────┘
```

### Achievement Badge Example
```
Unlocked:                  Locked:
┌─────┐                   ┌─────┐
│  ⭐ │ (Gold bg)         │  🔒 │ (Gray bg)
│Star │ (Bold text)       │Lock │ (Muted text)
└─────┘ (Has shadow)      └─────┘ (No shadow)
```

---

This visual guide ensures consistency across the entire profile screen design. All elements follow the premium dark luxury theme established in the main app.
