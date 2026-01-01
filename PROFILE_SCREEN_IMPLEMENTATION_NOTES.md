# Profile Screen Implementation Notes

## Architecture Overview

### State Management
The ProfileScreen uses `StatefulWidget` with:
- `_userName`: String - User's display name
- `_userEmail`: String - User's email
- `_totalQuizzes`: int - Number of quizzes taken
- `_highestScore`: int - Best quiz score
- `_averageScore`: double - Average quiz score
- `_userScores`: List<QuizScore> - All quiz results
- `_isLoading`: bool - Loading state during data fetch

### Data Loading
```dart
@override
void initState() {
  super.initState();
  _loadUserData(); // Loads data from repositories
}

Future<void> _loadUserData() async {
  // Fetches user info, scores, statistics
  // Updates state and sets _isLoading = false
}
```

## Widget Structure

### Main Build Method
```dart
Scaffold(
  backgroundColor: AppColors.background
  appBar: _buildAppBar()
  body: SafeArea(
    child: SingleChildScrollView(
      child: Padding(
        child: ConstrainedBox(
          maxWidth: 900px
          child: Column([
            _buildProfileHeader()
            _buildStatsSection()
            _buildProfileDetails()
            _buildAchievementsSection()
            _buildQuickActionsSection()
            _buildLastQuizSection() (conditional)
          ])
        )
      )
    )
  )
)
```

## Key Components Breakdown

### 1. App Bar (_buildAppBar)
- **Purpose**: Navigation and logout
- **Features**:
  - Back button in glassmorphic container
  - "Profile" title
  - Logout button with error color
  - Consistent with app theme

### 2. Profile Header (_buildProfileHeader)
- **Purpose**: User identification and branding
- **Components**:
  - Circular avatar (teal gradient)
  - User name (off-white)
  - Email (light gray with icon)
  - Glassmorphic container

### 3. Stats Section (_buildStatsSection + _buildStatCard)
- **Purpose**: Display key statistics
- **Logic**:
  - Responsive: stacks on mobile, grids on desktop
  - Creates 3 stat cards (Quizzes, Best, Average)
  - Each card uses different accent color

### 4. Profile Details (_buildProfileDetails + _buildDetailRow)
- **Purpose**: User information
- **Features**:
  - Icon + label pattern
  - Three rows with dividers
  - Glassmorphic container
  - Subtle borders

### 5. Achievements (_buildAchievementsSection + _buildAchievementBadge)
- **Purpose**: Gamification and user engagement
- **Features**:
  - Grid layout (3 cols mobile, 6 cols desktop)
  - Achievement counter badge
  - Unlock/locked visual states
  - Tap feedback with snackbar

### 6. Quick Actions (_buildQuickActionsSection + _buildActionButton)
- **Purpose**: Quick access to important features
- **Features**:
  - Responsive layout
  - Icon above label design
  - Glassmorphic styling
  - Snackbar feedback

### 7. Latest Quiz (_buildLastQuizSection + _buildLastQuizCard)
- **Purpose**: Show recent performance
- **Features**:
  - Color-coded by performance (green, teal, amber)
  - Progress bar visualization
  - Relative date formatting
  - Score display

## Method Reference

### Public Methods
```dart
// Build methods - UI rendering
PreferredSizeWidget _buildAppBar(BuildContext context)
Widget _buildProfileHeader()
Widget _buildStatsSection(bool isMobile)
Widget _buildStatCard(String label, String value, IconData icon, Color accentColor)
Widget _buildProfileDetails(bool isMobile)
Widget _buildDetailRow(String label, String value, IconData icon)
Widget _buildAchievementsSection(bool isMobile)
Widget _buildAchievementBadge({required IconData icon, required String label, required bool unlocked})
Widget _buildQuickActionsSection(bool isMobile)
Widget _buildActionButton(String label, IconData icon, Color accentColor, VoidCallback onTap)
Widget _buildLastQuizSection()
Widget _buildLastQuizCard(QuizScore score)

// Helper methods
String _formatDate(DateTime date)
List<Map<String, dynamic>> _getAchievements()
void _handleLogout()
void _showComingSoon(String feature)
void _showAchievementInfo(String title, bool unlocked)
```

### Data Methods
```dart
Future<void> _loadUserData() async
  // Fetches current user
  // Gets user scores
  // Gets best score
  // Gets average score
  // Updates state
```

## Color Mapping

### Text Colors
```dart
AppColors.headingText      // #EAEAEA - Titles
AppColors.bodyText         // #B0B0B0 - Body content
AppColors.secondaryText    // #8B8B8B - Captions
```

### Accent Colors
```dart
AppColors.accentTeal       // #14B8A6 - Secondary
AppColors.primary          // #1E3A8A - Royal Blue
AppColors.accent           // #D4AF37 - Gold
AppColors.success          // #10B981 - Green
AppColors.error            // #EF4444 - Red
AppColors.warning          // #F59E0B - Amber
```

### Surface Colors
```dart
AppColors.background       // #0F1419 - Main bg
AppColors.surface          // #1A1F2E - Cards
AppColors.surfaceLight     // #242D3D - Light surface
AppColors.border           // #3A4451 - Borders
```

## Gradient Usage

```dart
AppGradients.cardGradient           // Main card gradient
AppGradients.secondaryButtonGradient // Avatar (Teal)
AppGradients.primaryButtonGradient   // (Royal Blue)
AppGradients.goldGlowGradient        // (Gold accents)
```

## Shadow System

```dart
AppTheme.shadowSmall      // 6px blur - Cards
AppTheme.shadowMedium     // 12px blur - Containers
AppTheme.shadowsSmall     // [shadowSmall]
AppTheme.shadowsMedium    // [shadowMedium]
```

## Responsive Logic

```dart
final isMobile = MediaQuery.of(context).size.width < 768;

if (isMobile) {
  // Stack components vertically
  // Single column layouts
  // Full-width elements
} else {
  // Multi-column layouts
  // Side-by-side components
  // Constrained max width
}
```

## Performance Optimizations

1. **SingleChildScrollView**: Prevents overflow on smaller screens
2. **ConstrainedBox**: Limits max width on desktop
3. **Conditional Rendering**: Only builds last quiz if exists
4. **Efficient Rebuilds**: State updates only when needed
5. **Icon Reuse**: System icons don't require extra assets

## Data Flow

```
User Opens Profile
    ↓
initState() called
    ↓
_loadUserData() async
    ↓
Fetches from repositories
    ↓
setState() updates
    ↓
Loading state: false
    ↓
UI renders with data
```

## Error Handling

```dart
try {
  final user = authRepository.getCurrentUser()
  final scores = await scoreRepository.getUserScores()
  // ... fetch more data
  setState(() { ... })
} catch (e) {
  setState(() => _isLoading = false)
  // Error silently handled - shows loading state
}
```

## Navigation

```dart
// Back navigation
GestureDetector(
  onTap: () => Navigator.pop(context)
)

// Logout navigation
await authRepository.signOut()
Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginScreen()),
  (route) => false,
)
```

## Dialog Implementation

```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    backgroundColor: AppColors.surface
    title: Text('Logout')
    content: Text('Are you sure?')
    actions: [
      TextButton(Cancel)
      TextButton(Logout)
    ]
  )
)
```

## Snackbar Implementation

```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(message)
    backgroundColor: AppColors.surface
    behavior: SnackBarBehavior.floating
    shape: RoundedRectangleBorder(...)
    duration: Duration(seconds: 2)
  )
)
```

## Achievement Logic

```dart
List<Map<String, dynamic>> _getAchievements() {
  return [
    {
      'icon': Icons.flash_on,
      'label': 'First Quiz',
      'unlocked': _totalQuizzes >= 1,  // Logic-based
    },
    // ... more achievements
  ];
}

// Unlock conditions
_totalQuizzes >= 1        // First Quiz
_totalQuizzes >= 5        // Hot Streak
_averageScore > 50        // Improving
_averageScore >= 80       // Expert
_highestScore >= 20       // Master
```

## Score Formatting

```dart
_averageScore.toStringAsFixed(1)  // "78.5"
score.percentage                   // Calculated value
_formatDate(score.timestamp)       // "2 hours ago"
```

## Date Formatting Logic

```dart
// Relative dates
"Today"
"Yesterday"
"X days ago"
"X weeks ago"
"DD/MM/YYYY"
```

## Width-Based Logic

```dart
// Mobile detection
final isMobile = MediaQuery.of(context).size.width < 768;

// Max width constraint
final maxWidth = isMobile ? screenWidth : 900.0;
```

## UI Constants Usage

From AppTheme:
- `spacingSmall` (8px)
- `spacingMedium` (12px)
- `spacingLarge` (16px)
- `spacingXL` (24px)
- `radiusSmall` (8px)
- `radiusMedium` (12px)
- `radiusLarge` (16px)

From AppColors:
- All color constants
- Opacity variations with `.withOpacity()`

From AppGradients:
- Gradient definitions
- Used directly in BoxDecoration

## Testing Checklist

- [ ] Profile loads correctly
- [ ] Stats display proper values
- [ ] Avatar shows first letter
- [ ] Responsive layout on mobile
- [ ] Responsive layout on desktop
- [ ] No overflow on any size
- [ ] Achievements unlock properly
- [ ] Achievement tap shows snackbar
- [ ] Logout button opens dialog
- [ ] Logout dialog cancels properly
- [ ] Logout dialog logs out
- [ ] Back button navigates back
- [ ] Last quiz card displays
- [ ] Color coding works (green/teal/amber)
- [ ] All icons display correctly
- [ ] Text contrast is readable
- [ ] Spacing looks good
- [ ] Shadows render properly
- [ ] Borders are subtle
- [ ] Loading state shows spinner

## Maintenance Notes

### When Adding New Features
1. Follow the same widget pattern
2. Use AppTheme constants for spacing/sizing
3. Use AppColors for all colors
4. Use AppGradients for gradients
5. Implement responsive design
6. Add to appropriate section

### When Changing Colors
1. Update only in AppColors.dart
2. No hardcoded colors in ProfileScreen
3. Profile will automatically reflect changes

### When Changing Spacing
1. Update AppTheme constants if needed
2. ProfileScreen uses `AppTheme.spacing*`
3. All spacing automatically consistent

## Known Limitations & Future Enhancements

### Current
- Profile photo: Letter avatar only
- Edit profile: Not implemented (Coming soon)
- Settings: Not implemented (Coming soon)
- Help: Not implemented (Coming soon)

### Potential Enhancements
- Upload custom avatar image
- Edit profile information
- Theme preferences
- Notification settings
- Data export
- Privacy controls
- Achievement details
- Score history
- Performance charts

## Dependencies

### Imports
```dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_gradients.dart';
import '../constants/app_theme.dart';
import '../constants/design_system.dart';
import '../core/models/score.dart';
import '../core/repositories/service_locator.dart';
import '../screens/login_screen.dart';
```

### Required Models
- `QuizScore` - Contains score data

### Required Repositories
- `authRepository` - User authentication
- `scoreRepository` - Score data

---

This implementation maintains clean code, follows design system guidelines, and provides excellent user experience across all device sizes.
