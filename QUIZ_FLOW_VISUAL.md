# Quiz Flow Visualization

## 🎯 Quiz Question Flow with Dummy Data

```
START QUIZ
│
├─ Question 1/10: "Who developed Flutter?"
│   Options: [Google*, Facebook, Apple, Microsoft]
│   User selects: Google ✓
│   Score: 0 → 1
│   Progress: ▓░░░░░░░░░ 10%
│   [Delay 1s]
│
├─ Question 2/10: "Flutter uses which language?"
│   Options: [Kotlin, Dart*, Swift, Java]
│   User selects: Dart ✓
│   Score: 1 → 2
│   Progress: ▓▓░░░░░░░░ 20%
│   [Delay 1s]
│
├─ Question 3/10: "Which widget is used for layouts in Flutter?"
│   Options: [Container, Row, Column, All of the above*]
│   User selects: All of the above ✓
│   Score: 2 → 3
│   Progress: ▓▓▓░░░░░░░ 30%
│   [Delay 1s]
│
├─ Question 4/10: "What is the capital of France?"
│   Options: [London, Berlin, Paris*, Madrid]
│   User selects: London ✗
│   Score: 3 (no change)
│   Progress: ▓▓▓▓░░░░░░ 40%
│   [Delay 1s]
│
├─ Question 5/10: "Which planet is known as the Red Planet?"
│   Options: [Venus, Mars*, Jupiter, Saturn]
│   User selects: Mars ✓
│   Score: 3 → 4
│   Progress: ▓▓▓▓▓░░░░░ 50%
│   [Delay 1s]
│
├─ Question 6/10: "What is the largest ocean on Earth?"
│   Options: [Atlantic Ocean, Indian Ocean, Arctic Ocean, Pacific Ocean*]
│   User selects: Pacific Ocean ✓
│   Score: 4 → 5
│   Progress: ▓▓▓▓▓▓░░░░ 60%
│   [Delay 1s]
│
├─ Question 7/10: "Who painted the Mona Lisa?"
│   Options: [Vincent van Gogh, Leonardo da Vinci*, Pablo Picasso, Michelangelo]
│   User selects: Leonardo da Vinci ✓
│   Score: 5 → 6
│   Progress: ▓▓▓▓▓▓▓░░░ 70%
│   [Delay 1s]
│
├─ Question 8/10: "What is the smallest prime number?"
│   Options: [0, 1, 2*, 3]
│   User selects: 2 ✓
│   Score: 6 → 7
│   Progress: ▓▓▓▓▓▓▓▓░░ 80%
│   [Delay 1s]
│
├─ Question 9/10: "In which year did World War II end?"
│   Options: [1943, 1944, 1945*, 1946]
│   User selects: 1945 ✓
│   Score: 7 → 8
│   Progress: ▓▓▓▓▓▓▓▓▓░ 90%
│   [Delay 1s]
│
└─ Question 10/10: "Who wrote 'Romeo and Juliet'?"
    Options: [Charles Dickens, William Shakespeare*, Mark Twain, Jane Austen]
    User selects: William Shakespeare ✓
    Score: 8 → 9
    Progress: ▓▓▓▓▓▓▓▓▓▓ 100%
    [Auto-navigate to ResultScreen]
    
RESULT SCREEN
│
Final Score: 9/10
Percentage: 90%
Performance: "Outstanding! 🎉" (Green)
│
Options:
├─ Try Again → New QuizScreen (score reset to 0/10)
└─ Back to Home → HomeScreen
```

## 🎨 Visual Feedback Examples

### Correct Answer Selected (Green):
```
┌─────────────────────────────────────┐
│  ●  A  Google                 ✓     │  ← Green background
│                                     │     White check icon
│  Answer: CORRECT! +1 point          │
└─────────────────────────────────────┘
```

### Wrong Answer Selected (Red):
```
┌─────────────────────────────────────┐
│  ●  A  London                 ✗     │  ← Red background
│                                     │     White X icon
│  ○  C  Paris                  ✓     │  ← Green (correct answer shown)
│                                     │
│  Answer: INCORRECT! No points       │
└─────────────────────────────────────┘
```

### Unanswered (White):
```
┌─────────────────────────────────────┐
│  ●  A  Google                       │  ← White background
│                                     │     Indigo letter circle
│  ●  B  Facebook                     │
│                                     │
│  ●  C  Apple                        │
│                                     │
│  ●  D  Microsoft                    │
└─────────────────────────────────────┘
```

## 📊 Score Calculation Examples

### Example 1: Perfect Score
```
Questions Answered: 10/10
Correct Answers: 10
Score: 10/10
Percentage: 100%
Message: "Outstanding! 🎉"
Color: Green (✓)
```

### Example 2: Good Score
```
Questions Answered: 10/10
Correct Answers: 8
Score: 8/10
Percentage: 80%
Message: "Great Job! 👏"
Color: Green (✓)
```

### Example 3: Average Score
```
Questions Answered: 10/10
Correct Answers: 6
Score: 6/10
Percentage: 60%
Message: "Good Effort! 👍"
Color: Orange (⚠)
```

### Example 4: Low Score
```
Questions Answered: 10/10
Correct Answers: 3
Score: 3/10
Percentage: 30%
Message: "Keep Practicing! 💪"
Color: Red (✗)
```

## 🔄 State Flow Diagram

```
[QuizScreen Created]
        ↓
    _score = 0
    _currentQuestionIndex = 0
    _answered = false
        ↓
    [Display Question 1]
        ↓
    [User Taps Option]
        ↓
    _answered = true
    _selectedAnswerIndex = X
        ↓
    [Check Answer]
        ↓
    ┌───────────────┴───────────────┐
    │                               │
[If Correct]                  [If Wrong]
    │                               │
_score++                      (no change)
    │                               │
    └───────────────┬───────────────┘
                    ↓
            [Wait 1 second]
                    ↓
            [Check if more Q's]
                    ↓
        ┌───────────┴──────────┐
        │                      │
    [Yes: Q2-Q9]          [No: Q10]
        │                      │
_currentQuestionIndex++   Navigate to
_answered = false         ResultScreen
_selectedAnswerIndex=null (pass _score)
        │                      │
[Display Next Q]          [Show Results]
        │
    [Loop back]
```

## 📱 Screen Transitions

```
╔════════════════╗
║ SplashScreen   ║
║                ║
║   [QuizMaster] ║  ← Animated fade-in
║                ║     Auto-timer: 3s
╚═══════╤════════╝
        │ pushReplacement
        ↓
╔════════════════╗
║ LoginScreen    ║
║                ║
║   Email: ___   ║
║   Pass:  ___   ║  ← Validation
║                ║
║   [Login]      ║
╚═══════╤════════╝
        │ pushReplacement
        ↓
╔════════════════╗
║ HomeScreen     ║
║                ║
║ [Start Quiz]   ║  ← 3 animated cards
║ [Categories]   ║     Fade + Slide
║ [Leaderboard]  ║
╚═══════╤════════╝
        │ push
        ↓
╔════════════════╗
║ QuizScreen     ║
║                ║
║ Q1/10  Score:0 ║  ← Progress bar
║ ▓░░░░░░░░░     ║
║                ║
║ [Question?]    ║  ← White card
║                ║
║ ● A Option     ║  ← 4 buttons
║ ● B Option     ║     Visual feedback
║ ● C Option     ║     1s auto-advance
║ ● D Option     ║
╚═══════╤════════╝
        │ (after Q10)
        │ pushReplacement
        ↓
╔════════════════╗
║ ResultScreen   ║
║                ║
║   🏆           ║  ← Animated trophy
║                ║
║ Your Score     ║
║    9/10        ║  ← Large display
║                ║
║ 90% Correct    ║  ← Percentage badge
║                ║
║ Outstanding!🎉 ║  ← Performance msg
║                ║
║ [Try Again]    ║  ← Reset & restart
║ [Back to Home] ║  ← Clear stack
╚════════════════╝
```

## 🎮 Interactive Elements

### QuizScreen - Option Buttons:

```
Before Answer:
┌──────────────────────────────┐
│  [A]  Google                 │  ← Tap to select
│                              │     White background
│  [B]  Facebook               │     Indigo circle
│                              │     Black text
│  [C]  Apple                  │
│                              │
│  [D]  Microsoft              │
└──────────────────────────────┘

After Correct Answer:
┌──────────────────────────────┐
│  [✓]  Google                 │  ← GREEN background
│                              │     White check icon
│  [B]  Facebook               │     White text
│                              │     3px green border
│  [C]  Apple                  │
│                              │
│  [D]  Microsoft              │
└──────────────────────────────┘

After Wrong Answer:
┌──────────────────────────────┐
│  [✓]  Google                 │  ← GREEN (correct)
│                              │
│  [✗]  Facebook               │  ← RED (selected wrong)
│                              │
│  [C]  Apple                  │  ← WHITE (others)
│                              │
│  [D]  Microsoft              │
└──────────────────────────────┘
```

## 🔢 Data Structure

### Question Object:
```dart
QuizQuestion {
  question: String
  options: List<String>[4]
  correctAnswerIndex: int (0-3)
}
```

### Example:
```dart
{
  question: "Who developed Flutter?",
  options: ["Google", "Facebook", "Apple", "Microsoft"],
  correctAnswerIndex: 0  // "Google" at index 0
}
```

### Answer Validation:
```dart
userSelected = 0  // User tapped "Google"
correctAnswer = 0 // correctAnswerIndex

if (userSelected == correctAnswer) {
  // GREEN feedback
  score++  // Increment score
} else {
  // RED feedback on selected
  // GREEN feedback on correct
  // No score change
}
```

## 📈 Progress Bar Behavior

```
Question 1:  ▓░░░░░░░░░  10%  (1/10)
Question 2:  ▓▓░░░░░░░░  20%  (2/10)
Question 3:  ▓▓▓░░░░░░░  30%  (3/10)
Question 4:  ▓▓▓▓░░░░░░  40%  (4/10)
Question 5:  ▓▓▓▓▓░░░░░  50%  (5/10)
Question 6:  ▓▓▓▓▓▓░░░░  60%  (6/10)
Question 7:  ▓▓▓▓▓▓▓░░░  70%  (7/10)
Question 8:  ▓▓▓▓▓▓▓▓░░  80%  (8/10)
Question 9:  ▓▓▓▓▓▓▓▓▓░  90%  (9/10)
Question 10: ▓▓▓▓▓▓▓▓▓▓ 100%  (10/10) → Auto to Results
```

## 🎯 Complete Test Scenario

```
1. Launch App
   ✓ Splash appears with animation
   ✓ Auto-navigate after 3s

2. Login
   ✓ Enter: test@example.com / password
   ✓ Tap Login button
   ✓ Navigate to Home

3. Start Quiz
   ✓ Tap "Start Quiz" card
   ✓ See progress: Question 1/10, Score: 0

4. Answer Questions
   Q1: "Who developed Flutter?"
   ✓ Tap "Google"
   ✓ See GREEN feedback ✓
   ✓ Score becomes 1
   ✓ Auto-advance to Q2

   Q2: "Flutter uses which language?"
   ✓ Tap "Dart"
   ✓ See GREEN feedback ✓
   ✓ Score becomes 2
   ✓ Auto-advance to Q3

   Q3: "Which widget is used for layouts?"
   ✓ Tap "All of the above"
   ✓ See GREEN feedback ✓
   ✓ Score becomes 3
   ✓ Auto-advance to Q4

   Q4-Q10: Continue answering...
   ✓ Progress bar fills to 100%
   ✓ Score increments on correct answers

5. View Results
   ✓ Auto-navigate after Q10
   ✓ See trophy animation
   ✓ Final score displays (e.g., 8/10)
   ✓ Percentage shows (80%)
   ✓ Message: "Great Job! 👏" in GREEN

6. Options
   Option A: Try Again
   ✓ Tap "Try Again"
   ✓ New quiz starts
   ✓ Score reset to 0/10
   ✓ Back at Q1

   Option B: Back to Home
   ✓ Tap "Back to Home"
   ✓ Return to main menu
   ✓ Can start new quiz anytime
```

---

**Visual guide complete! Use this to understand the quiz flow and interactions.** 🎯
