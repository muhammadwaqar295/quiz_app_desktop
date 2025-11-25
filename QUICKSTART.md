# QuizMaster - Quick Start Guide

## 🚀 Running the App

### Prerequisites Check
```bash
# Check Flutter installation
flutter doctor

# Ensure you see:
# ✓ Flutter (Channel stable)
# ✓ Android toolchain
# ✓ Chrome (for web)
# ✓ VS Code or Android Studio
```

### Installation Steps

1. **Navigate to project directory:**
   ```bash
   cd c:\Users\Admin\Documents\GitHub\quizapp
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Verify no errors:**
   ```bash
   flutter analyze
   ```

4. **Run on your device:**
   ```bash
   # List available devices
   flutter devices

   # Run on specific device
   flutter run -d <device-id>

   # Run on Chrome (web)
   flutter run -d chrome

   # Run on Windows
   flutter run -d windows
   ```

### Hot Reload During Development
- Press `r` in terminal for hot reload
- Press `R` in terminal for hot restart
- Press `q` to quit

---

## 🧪 Testing the App Flow

### Complete User Journey

#### 1. **Launch & Splash (0-3 seconds)**
   - ✓ See animated QuizMaster logo
   - ✓ Gradient background appears
   - ✓ Automatically navigates to Login

#### 2. **Login Screen**
   - ✓ Try empty login → See error message
   - ✓ Try invalid email (no @) → See error
   - ✓ Enter any valid email and password
   - ✓ Click Login → Navigate to Home

   **Test Credentials:**
   - Email: `test@example.com`
   - Password: `password123`
   (Any valid format works - no real authentication)

#### 3. **Sign Up Flow (Optional)**
   - Click "Sign Up" link from Login
   - ✓ Test empty fields → See error
   - ✓ Test invalid email → See error
   - ✓ Test short password → See error
   - ✓ Test mismatched passwords → See error
   - ✓ Enter valid details → Success message
   - ✓ Redirected back to Login

   **Valid Sign Up Example:**
   - Email: `newuser@test.com`
   - Password: `password123`
   - Confirm: `password123`

#### 4. **Home Screen**
   - ✓ See 3 animated cards appear
   - ✓ Click "Categories" → See "Coming Soon" message
   - ✓ Click "Leaderboard" → View leaderboard
   - ✓ Go back to Home
   - ✓ Click "Start Quiz" → Begin quiz

#### 5. **Quiz Experience**
   - ✓ See progress bar (1/10)
   - ✓ Read first question
   - ✓ Select an answer
   - ✓ See green (correct) or red (wrong)
   - ✓ Automatic advance to next question
   - ✓ Watch score update at top
   - ✓ Complete all 10 questions

   **10 Questions to Answer:**
   1. Capital of France
   2. Red Planet
   3. Largest ocean
   4. Mona Lisa painter
   5. Smallest prime number
   6. WWII end year
   7. Gold chemical symbol
   8. Number of continents
   9. Speed of light
   10. Romeo and Juliet author

#### 6. **Results Screen**
   - ✓ See animated trophy icon
   - ✓ View final score (X/10)
   - ✓ See performance message
   - ✓ See percentage
   - ✓ Click "Try Again" → Restart quiz
   - ✓ OR click "Back to Home" → Return to menu

#### 7. **Leaderboard Screen**
   - ✓ See top 3 podium (Gold, Silver, Bronze)
   - ✓ Scroll through ranks 4-10
   - ✓ View scores and rankings
   - ✓ Click back button → Return to Home

---

## 🎯 Feature Testing Checklist

### Visual & UI Tests
- [ ] All screens have gradient backgrounds
- [ ] Text is readable with Poppins font
- [ ] Buttons have proper elevation shadows
- [ ] Cards have rounded corners
- [ ] Icons display correctly
- [ ] Colors match design system

### Animation Tests
- [ ] Splash screen fade-in works
- [ ] Home screen cards animate in sequence
- [ ] Quiz answers show visual feedback
- [ ] Result screen trophy animates
- [ ] Transitions are smooth

### Navigation Tests
- [ ] Splash → Login (automatic)
- [ ] Login ↔ SignUp (bidirectional)
- [ ] Login → Home (on success)
- [ ] Home → Quiz → Results → Home (full flow)
- [ ] Home → Leaderboard → Home
- [ ] Back button works on all screens

### Validation Tests

**Login Screen:**
- [ ] Empty email/password shows error
- [ ] Invalid email format shows error
- [ ] Valid credentials proceed

**SignUp Screen:**
- [ ] Empty fields show error
- [ ] Invalid email shows error
- [ ] Short password (<6 chars) shows error
- [ ] Mismatched passwords show error
- [ ] Valid signup shows success

**Quiz Screen:**
- [ ] Progress bar updates correctly
- [ ] Score increments on correct answers
- [ ] Cannot select after answering
- [ ] Visual feedback for correct/wrong
- [ ] All 10 questions display
- [ ] Auto-advance works

### Data Tests
- [ ] Quiz has 10 working questions
- [ ] Each question has 4 options
- [ ] Correct answers are accurate
- [ ] Leaderboard shows 10 entries
- [ ] Scores are in descending order
- [ ] Rankings are correct (1-10)

### Edge Cases
- [ ] Rapid button clicks don't break flow
- [ ] Back button during quiz works
- [ ] Screen rotation (if applicable)
- [ ] Different screen sizes
- [ ] Keyboard appearance doesn't break layout

---

## 🐛 Common Issues & Solutions

### Issue: "google_fonts not found"
**Solution:**
```bash
flutter clean
flutter pub get
```

### Issue: "screens/xxx_screen.dart not found"
**Solution:**
- Ensure all screen files are in `lib/screens/` directory
- Check file names match imports exactly
- Run `flutter pub get` again

### Issue: Animations are choppy
**Solution:**
- Run in Release mode: `flutter run --release`
- Debug mode has extra overhead
- Try on physical device instead of emulator

### Issue: "Cannot find Chrome" (Web)
**Solution:**
```bash
flutter config --enable-web
flutter run -d chrome
```

### Issue: Hot reload not working
**Solution:**
- Press `R` for hot restart (capital R)
- Sometimes full restart is needed for StatefulWidget changes

---

## 📱 Platform-Specific Instructions

### Android
```bash
# Run on connected Android device
flutter run

# Build APK
flutter build apk --release

# APK location:
# build/app/outputs/flutter-apk/app-release.apk
```

### iOS (Mac required)
```bash
# Run on iOS simulator
flutter run -d iPhone

# Build for iOS
flutter build ios --release
```

### Windows
```bash
# Run on Windows
flutter run -d windows

# Build Windows app
flutter build windows --release
```

### Web
```bash
# Run on Chrome
flutter run -d chrome

# Build for web
flutter build web --release
# Output in: build/web/
```

---

## 🎨 Customization Quick Guide

### Change App Colors
Edit each screen file's gradient colors:
```dart
colors: [
  Color(0xFF6366F1),  // Your color 1
  Color(0xFF8B5CF6),  // Your color 2
  Color(0xFFEC4899),  // Your color 3
]
```

### Change App Name
1. Update `main.dart`:
   ```dart
   title: 'Your App Name',
   ```

2. Update `pubspec.yaml`:
   ```yaml
   name: yourappname
   ```

3. Update platform-specific files (AndroidManifest.xml, Info.plist, etc.)

### Add More Questions
Edit `lib/screens/quiz_screen.dart`:
```dart
final List<QuizQuestion> _questions = [
  QuizQuestion(
    question: 'Your question?',
    options: ['A', 'B', 'C', 'D'],
    correctAnswerIndex: 0,  // 0-3
  ),
  // Add more questions...
];
```

### Change Font
Edit `main.dart`:
```dart
textTheme: GoogleFonts.robotoTextTheme(),  // Or any Google Font
```

---

## 📊 Performance Tips

### For Smooth Animations
```bash
# Run in profile mode for testing performance
flutter run --profile

# Or release mode for best performance
flutter run --release
```

### Reduce Build Time
```bash
# Clean build artifacts
flutter clean

# Get dependencies
flutter pub get

# Run with cached kernel
flutter run --enable-experiment=sound-null-safety
```

---

## 🎓 Learning Resources

### Understanding the Code
1. **Start with:** `main.dart` - App entry point
2. **Then explore:** `screens/splash_screen.dart` - Simplest screen
3. **Study:** `screens/quiz_screen.dart` - Most complex logic
4. **Review:** `screens/home_screen.dart` - Animation examples

### Key Concepts Used
- StatefulWidget vs StatelessWidget
- Navigator for routing
- AnimationController for animations
- TextEditingController for inputs
- ListView.builder for lists
- Container decoration for styling
- GoogleFonts for typography

### Flutter Documentation
- [Flutter Animations](https://flutter.dev/docs/development/ui/animations)
- [Navigation](https://flutter.dev/docs/cookbook/navigation)
- [Forms & Validation](https://flutter.dev/docs/cookbook/forms)
- [Material Design](https://flutter.dev/docs/development/ui/widgets/material)

---

## 🎉 Next Steps

After familiarizing yourself with the app:

1. **Add Backend:**
   - Integrate Firebase for authentication
   - Store questions in Firestore
   - Implement real leaderboard

2. **Enhance Features:**
   - Add quiz categories
   - Implement timer per question
   - Add difficulty levels
   - Include sound effects

3. **Improve UX:**
   - Add loading states
   - Implement offline mode
   - Add user profiles
   - Include quiz history

4. **Polish:**
   - Add app icon
   - Create splash screen asset
   - Add sound effects
   - Implement haptic feedback

---

## 📞 Support

If you encounter issues:
1. Check error messages in terminal
2. Run `flutter doctor` to verify setup
3. Search error on [StackOverflow](https://stackoverflow.com/questions/tagged/flutter)
4. Review [Flutter documentation](https://flutter.dev/docs)

---

**Happy Coding! 🚀**

Remember: This is a fully functional starting point. Customize it, enhance it, and make it your own!
