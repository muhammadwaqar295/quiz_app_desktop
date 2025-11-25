# QuizMaster - Flutter Quiz App

A professional, feature-rich Quiz Application built with Flutter featuring modern UI/UX design, smooth animations, and comprehensive quiz functionality.

## ✨ Features

### 🎬 Screens Included

1. **Splash Screen**
   - Animated app logo with fade-in effect
   - Modern gradient background (Indigo → Purple → Pink)
   - Auto-navigation to Login Screen after 3 seconds

2. **Login Screen**
   - Email and password input fields with validation
   - Toggle password visibility
   - Error message display
   - Navigation to Sign Up screen
   - Modern gradient background with rounded, styled inputs

3. **Sign Up Screen**
   - Email, password, and confirm password fields
   - Input validation (email format, password length, password match)
   - Success message on account creation
   - Navigation back to Login screen

4. **Home Screen / Main Page**
   - Gradient background with modern design
   - App logo at top
   - Three animated card-style buttons:
     - **Start Quiz**: Navigate to quiz questions
     - **Categories**: Placeholder for future feature
     - **Leaderboard**: View top performers
   - Smooth fade-in and slide animations for cards

5. **Quiz Screen**
   - Question displayed in a styled card with shadow
   - Four answer options as large elevated buttons
   - Linear progress bar showing current question / total
   - Real-time score tracking
   - Visual feedback for correct/incorrect answers
   - Automatic transition to next question
   - 10 dummy quiz questions included

6. **Result Screen**
   - Large animated score display
   - Performance message based on score percentage
   - Color-coded results (Green/Orange/Red)
   - "Try Again" button to restart quiz
   - "Back to Home" button
   - Smooth scale and fade animations

7. **Leaderboard Screen**
   - Top 3 podium display with gold, silver, bronze styling
   - Scrollable list of remaining participants
   - Card-based design for each entry
   - Rank badges and score display
   - 10 dummy leaderboard entries

### 🎨 Design Features

- **Modern Color Palette**: Indigo (#6366F1), Purple (#8B5CF6), Pink (#EC4899)
- **Google Fonts**: Uses Poppins font family throughout
- **Smooth Animations**: Fade-in, slide, and scale transitions
- **Gradient Backgrounds**: Beautiful multi-color gradients
- **Rounded Corners**: Modern card-based UI with shadows
- **Responsive Design**: Works on various screen sizes
- **Material Design 3**: Latest Flutter design system

### 🔒 Technical Features

- **Null Safety**: Full null safety implementation
- **State Management**: StatefulWidget-based state management
- **Navigation**: Proper Navigator.push and Navigator.pushReplacement
- **Input Validation**: Email format, password strength checks
- **Custom Animations**: AnimationController with curves
- **Clean Architecture**: Organized screen structure

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point
└── screens/
    ├── splash_screen.dart         # Animated splash screen
    ├── login_screen.dart          # User login
    ├── signup_screen.dart         # User registration
    ├── home_screen.dart           # Main menu
    ├── quiz_screen.dart           # Quiz gameplay
    ├── result_screen.dart         # Score display
    └── leaderboard_screen.dart    # Top scores
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or iOS Simulator

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd quizapp
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## 📦 Dependencies

- `google_fonts: ^6.1.0` - Modern typography
- `cupertino_icons: ^1.0.8` - iOS-style icons

## 🎮 How to Use

1. **Launch the app** - View the animated splash screen
2. **Login** - Enter any email and password (validation demo only)
3. **Explore Home** - Choose from Start Quiz, Categories, or Leaderboard
4. **Take Quiz** - Answer 10 questions and see your score
5. **View Results** - Check your performance and retry
6. **Leaderboard** - See top performers (dummy data)

## 🔮 Future Enhancements

- Firebase authentication integration
- Backend API for questions and leaderboard
- Multiple quiz categories
- Difficulty levels
- Timer for questions
- Sound effects and haptic feedback
- Social sharing
- User profiles and avatars
- Quiz history and statistics
- Multiplayer mode

## 📝 Notes

- Currently uses dummy/local data for questions and leaderboard
- No backend or Firebase integration yet
- All validation is frontend only
- Perfect starting point for a complete quiz application

## 👨‍💻 Development

Built with Flutter, this app demonstrates:
- Modern Flutter UI design patterns
- Animation techniques
- Navigation flows
- Form validation
- State management
- Responsive layouts

## 📄 License

This project is available for personal and educational use.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
