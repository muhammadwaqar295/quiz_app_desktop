# QuizMaster App - Screen Flow & Features

## 📱 Complete Screen Navigation Flow

```
SplashScreen (3 sec auto-navigate)
    ↓
LoginScreen ←→ SignUpScreen
    ↓
HomeScreen
    ├── Start Quiz → QuizScreen → ResultScreen
    │                                 ↓
    │                           (Retry or Home)
    ├── Categories (Coming Soon)
    └── Leaderboard → LeaderboardScreen
```

## 🎨 Screen Details

### 1. SplashScreen (`screens/splash_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple → Pink
- White rounded square container with quiz icon
- "QuizMaster" title in bold white Poppins font
- "Test Your Knowledge" subtitle

**Animations:**
- Fade-in animation (1.5s duration)
- Auto-navigation after 3 seconds

**Navigation:**
- → LoginScreen (automatic)

---

### 2. LoginScreen (`screens/login_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple
- White icon container at top
- "Welcome Back!" heading
- Email and password input fields with icons
- Password visibility toggle
- Error message container (red background when shown)
- White elevated login button
- "Don't have an account? Sign Up" link at bottom

**Functionality:**
- Email validation (checks for @ symbol)
- Password field with show/hide toggle
- Error messages for empty fields and invalid email
- Form validation before navigation

**Navigation:**
- → SignUpScreen (via Sign Up link)
- → HomeScreen (on successful login)

---

### 3. SignUpScreen (`screens/signup_screen.dart`)
**Visual Design:**
- Gradient background: Purple → Pink
- Person add icon in white container
- "Create Account" heading
- Email, password, and confirm password fields
- Password visibility toggles for both password fields
- Error message container
- White elevated sign up button
- "Already have an account? Login" link

**Validation:**
- Email format check (@ and . required)
- Password minimum 6 characters
- Password and confirm password must match
- Shows specific error messages for each validation

**Navigation:**
- ← LoginScreen (via Login link or after success)
- Success SnackBar message on account creation

---

### 4. HomeScreen (`screens/home_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple → Pink
- White rounded square app logo at top
- "QuizMaster" title and "Challenge Yourself!" subtitle
- Three large animated cards:
  1. **Start Quiz** - White card with play icon (Indigo)
  2. **Categories** - White card with category icon (Purple)
  3. **Leaderboard** - White card with leaderboard icon (Pink)

**Animations:**
- Staggered fade-in animations for each card
- Slide-up transitions with 200ms delays
- Each card has elevation shadow

**Functionality:**
- Start Quiz navigates to quiz
- Categories shows "coming soon" SnackBar
- Leaderboard navigates to leaderboard screen

**Navigation:**
- → QuizScreen (Start Quiz button)
- → LeaderboardScreen (Leaderboard button)

---

### 5. QuizScreen (`screens/quiz_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple
- Progress bar at top with question number and score
- White card containing the question
- Four option buttons (A, B, C, D) with:
  - Letter circle on left
  - Option text
  - Hover/tap effects

**Quiz Data:**
- 10 pre-loaded questions covering various topics:
  - Geography (Paris, Pacific Ocean)
  - Science (Mars, Speed of light, Gold symbol)
  - History (WWII, Shakespeare)
  - Math (Prime numbers)
  - General knowledge (Continents)

**Functionality:**
- Linear progress bar updates per question
- Real-time score tracking
- Visual feedback on answers:
  - Green for correct answer
  - Red for wrong selection
  - Check/cross icons appear
- 1-second delay before next question
- Automatic navigation to results after last question

**Answer Feedback:**
- Selected answer highlighted
- Correct answer always shown in green
- Wrong answer (if selected) shown in red
- Brief pause before moving to next question

**Navigation:**
- → ResultScreen (after completing all questions)

---

### 6. ResultScreen (`screens/result_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple → Pink
- Animated trophy icon (color-coded by performance)
- Performance message based on score:
  - 90%+: "Outstanding! 🎉" (Green)
  - 70-89%: "Great Job! 👏" (Green)
  - 50-69%: "Good Effort! 👍" (Orange)
  - <50%: "Keep Practicing! 💪" (Red)
- Large white card showing:
  - "Your Score" label
  - Score display (e.g., "7/10")
  - Percentage badge
- "Try Again" button (white, elevated)
- "Back to Home" button (outlined)

**Animations:**
- Scale animation for trophy icon (elastic effect)
- Fade-in animation for entire content

**Score Calculation:**
- Displays score out of total questions
- Shows percentage
- Color-coded performance levels

**Navigation:**
- → QuizScreen (Try Again button - restarts quiz)
- → HomeScreen (Back to Home button - clears navigation stack)

---

### 7. LeaderboardScreen (`screens/leaderboard_screen.dart`)
**Visual Design:**
- Gradient background: Indigo → Purple
- Back button and "Leaderboard" title in header
- Top 3 podium display:
  - 1st place: Gold, tallest podium (trophy icon)
  - 2nd place: Silver, medium podium (medal icon)
  - 3rd place: Bronze, shortest podium (premium icon)
- White rounded container for remaining entries
- Each entry card shows:
  - Rank number in circle
  - Avatar (first letter of name)
  - Full name
  - Score badge

**Dummy Data:**
- 10 pre-populated entries
- Scores range from 950 (1st) to 750 (10th)
- Diverse names for realistic appearance

**Podium Features:**
- 3D-style podium with different heights
- Color-coded by rank (Gold/Silver/Bronze)
- Icons for each position
- Names abbreviated to fit

**List Features:**
- Scrollable list for ranks 4-10
- Card-based design with shadows
- Consistent styling and spacing

**Navigation:**
- ← HomeScreen (back button)

---

## 🎨 Design System

### Color Palette
- **Primary**: #6366F1 (Indigo)
- **Secondary**: #8B5CF6 (Purple)
- **Accent**: #EC4899 (Pink)
- **Success**: Green
- **Warning**: Orange
- **Error**: Red
- **Text Dark**: #1F2937
- **Text Gray**: #6B7280

### Typography (Google Fonts - Poppins)
- **Headings**: Bold, 28-42px
- **Subheadings**: Semi-bold, 20-24px
- **Body**: Regular/Medium, 14-18px
- **Buttons**: Bold, 18px

### UI Components
- **Cards**: Rounded corners (15-25px), elevation shadows
- **Buttons**: 55-60px height, rounded (15px)
- **Input Fields**: Rounded (15px), semi-transparent fill
- **Icons**: 24-70px depending on context

### Animations
- **Duration**: 600-1500ms
- **Curves**: easeIn, easeOut, elasticOut
- **Types**: Fade, Slide, Scale
- **Delays**: Staggered (100-200ms)

---

## 📊 Quiz Question Structure

Each question includes:
- Question text (string)
- 4 options (array of strings)
- Correct answer index (0-3)

**Sample Question:**
```dart
QuizQuestion(
  question: 'What is the capital of France?',
  options: ['London', 'Berlin', 'Paris', 'Madrid'],
  correctAnswerIndex: 2,
)
```

---

## 🔄 State Management

### Screen States
- **SplashScreen**: Timer-based navigation
- **LoginScreen**: Form state, error messages, password visibility
- **SignUpScreen**: Form state, validation errors, password toggles
- **HomeScreen**: Animation controllers
- **QuizScreen**: Current question index, score, selected answer, answered state
- **ResultScreen**: Score data, animations
- **LeaderboardScreen**: Stateless with static data

### Data Flow
```
User Input → Validation → State Update → UI Render → Navigation
```

---

## ✅ Validation Rules

### Email Validation
- Must contain '@' symbol
- Must contain '.' in domain
- No empty values

### Password Validation
- Minimum 6 characters
- No maximum limit
- Must match confirmation (signup)

### Quiz Validation
- Must select an answer
- Cannot change answer after submission
- Score calculated on correct selections

---

## 🎯 User Experience Features

1. **Immediate Feedback**: Visual cues for all actions
2. **Error Prevention**: Validation before navigation
3. **Clear Navigation**: Back buttons and intuitive flow
4. **Animations**: Smooth transitions between screens
5. **Accessibility**: High contrast, readable fonts
6. **Responsive**: Adapts to different screen sizes
7. **Performance**: Optimized animations and rendering

---

## 📝 Code Organization

### Best Practices Implemented
- ✅ Separate files for each screen
- ✅ Consistent naming conventions
- ✅ Proper widget composition
- ✅ Resource management (disposing controllers)
- ✅ Null safety throughout
- ✅ Comments for complex logic
- ✅ Reusable widgets where appropriate
- ✅ Clean import structure

### File Naming
- snake_case for file names
- PascalCase for class names
- camelCase for variables and methods

---

## 🚀 Running the App

1. Ensure Flutter is installed and configured
2. Run `flutter pub get` to install dependencies
3. Launch an emulator or connect a device
4. Run `flutter run` to start the app
5. The app will start with the SplashScreen

---

## 📸 Screen Highlights

### Key Features Summary
- **7 Complete Screens**: All functional and interconnected
- **Modern UI**: Material Design 3 with custom styling
- **Smooth Animations**: Professional polish
- **10 Quiz Questions**: Ready-to-use content
- **10 Leaderboard Entries**: Sample data included
- **Full Navigation**: Proper routing throughout
- **Input Validation**: Client-side form checking
- **Error Handling**: User-friendly error messages
- **Responsive Design**: Works on various devices
- **Google Fonts**: Professional typography

---

## 🎨 Customization Points

Easy to customize:
1. **Colors**: Change gradient colors in each screen
2. **Fonts**: Swap Poppins for another Google Font
3. **Questions**: Edit the questions list in QuizScreen
4. **Leaderboard**: Modify dummy data or connect to backend
5. **Animations**: Adjust duration and curves
6. **Branding**: Change app name, icon, and colors

---

**Built with ❤️ using Flutter**
