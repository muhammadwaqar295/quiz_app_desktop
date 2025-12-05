import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_gradients.dart';
import '../services/firebase_service.dart';
import 'result_screen.dart';

// Quiz Question Model
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _answered = false;
  bool _isLoading = true;
  List<QuizQuestion> _questions = [];
  final List<Map<String, dynamic>> _userAnswers = [];
  final FirebaseService _firebaseService = FirebaseService();

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      final questionsData = await _firebaseService.getAllQuestions();
      setState(() {
        _questions = questionsData
            .map(
              (q) => QuizQuestion(
                question: q['question'] ?? 'Question',
                options: List<String>.from(q['options'] ?? []),
                correctAnswerIndex: q['correctAnswerIndex'] ?? 0,
              ),
            )
            .toList();
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error loading questions: $e',
              style: GoogleFonts.poppins(color: Colors.white),
            ),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.fixed,
            duration: const Duration(seconds: 3),
          ),
        );
        setState(() => _isLoading = false);
      }
    }
  }

  void _handleAnswer(int selectedIndex) {
    if (_answered) return;

    setState(() {
      _selectedAnswerIndex = selectedIndex;
      _answered = true;

      final isCorrect =
          selectedIndex == _questions[_currentQuestionIndex].correctAnswerIndex;
      if (isCorrect) _score++;

      _userAnswers.add({
        'questionId': _currentQuestionIndex,
        'question': _questions[_currentQuestionIndex].question,
        'userAnswer': selectedIndex,
        'correctAnswer': _questions[_currentQuestionIndex].correctAnswerIndex,
        'isCorrect': isCorrect,
      });
    });

    // Move to next question or finish quiz
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswerIndex = null;
          _answered = false;
        });
      } else {
        _finishQuiz();
      }
    });
  }

  Future<void> _finishQuiz() async {
    final user = _firebaseService.getCurrentUser();

    if (user != null) {
      try {
        await _firebaseService.saveScore(
          userId: user.uid,
          userName: user.email ?? 'User',
          score: _score,
          totalQuestions: _questions.length,
          category: 'General',
          answers: _userAnswers,
        );
      } catch (e) {
        // Silently continue - score may fail but quiz results still show
        assert(() {
          debugPrint('Error saving score: $e');
          return true;
        }());
      }
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultScreen(score: _score, totalQuestions: _questions.length),
        ),
      );
    }
  }

  Color _getOptionColor(int index) {
    if (!_answered) {
      return Colors.white;
    }

    if (index == _questions[_currentQuestionIndex].correctAnswerIndex) {
      return Colors.green;
    }

    if (index == _selectedAnswerIndex) {
      return Colors.red;
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: AppGradients.mainGradient),
          child: const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        ),
      );
    }

    if (_questions.isEmpty) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: AppGradients.mainGradient),
          child: const Center(
            child: Text(
              'No questions available',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Progress Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${_currentQuestionIndex + 1}/${_questions.length}',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Score: $_score',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white.withOpacity(0.3),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),

              // Question Card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // Question Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Text(
                          currentQuestion.question,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1F2937),
                            height: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Options
                      Expanded(
                        child: ListView.builder(
                          itemCount: currentQuestion.options.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: _buildOptionButton(
                                option: currentQuestion.options[index],
                                index: index,
                                optionLetter: String.fromCharCode(65 + index),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton({
    required String option,
    required int index,
    required String optionLetter,
  }) {
    final isSelected = _selectedAnswerIndex == index;
    final color = _getOptionColor(index);
    final isCorrect =
        index == _questions[_currentQuestionIndex].correctAnswerIndex;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleAnswer(index),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected
                  ? (_answered && isCorrect ? Colors.green : Colors.red)
                  : Colors.white.withOpacity(0.3),
              width: isSelected ? 3 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              // Option Letter Circle
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _answered
                      ? (isCorrect
                            ? AppColors.success
                            : (isSelected
                                  ? AppColors.error
                                  : AppColors.primary))
                      : AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: _answered && (isCorrect || isSelected)
                      ? Icon(
                          isCorrect ? Icons.check : Icons.close,
                          color: Colors.white,
                          size: 24,
                        )
                      : Text(
                          optionLetter,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 16),

              // Option Text
              Expanded(
                child: Text(
                  option,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: _answered
                        ? (isCorrect || isSelected
                              ? Colors.white
                              : AppColors.darkText)
                        : AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
