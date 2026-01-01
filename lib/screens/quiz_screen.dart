import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/design_system.dart';

import '../core/models/quiz_question.dart';
import '../core/models/score.dart';
import '../core/repositories/service_locator.dart';
import '../utils/responsive.dart';
import '../widgets/keyboard_handler.dart';

import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with KeyboardHandlerMixin {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _answered = false;
  bool _isLoading = true;
  List<QuizQuestion> _questions = [];
  final List<Map<String, dynamic>> _userAnswers = [];
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _loadQuestions();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    try {
      final questionsData = await quizRepository.getAllQuestions();
      setState(() {
        _questions = questionsData;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error loading questions: $e',
              style: AppDesign.label,
            ),
            backgroundColor: AppDesign.accentCyan,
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
    final currentUser = authRepository.getCurrentUser();

    if (currentUser != null) {
      try {
        final score = QuizScore(
          id: 'score_${DateTime.now().millisecondsSinceEpoch}',
          userId: currentUser.uid,
          userName: currentUser.email,
          score: _score,
          totalQuestions: _questions.length,
          category: 'General',
          answers: _userAnswers,
        );
        await scoreRepository.saveScore(score);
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
        backgroundColor: AppDesign.bgPrimary,
        body: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: AppDesign.bgPrimary,
        body: const Center(
          child: Text(
            'No questions available',
            style: TextStyle(color: Colors.black54, fontSize: 18),
          ),
        ),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;
    final isDesktop = ResponsiveHelper.isDesktop(context);
    final padding = isDesktop
        ? EdgeInsets.symmetric(
            horizontal: AppDesign.spacingXl,
            vertical: AppDesign.spacingLg,
          )
        : ResponsiveHelper.getResponsivePadding(context);
    final maxWidth = isDesktop ? 800.0 : double.infinity;

    return KeyboardNavigationHandler(
      onEscape: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit Quiz?'),
            content: const Text('Are you sure you want to exit the quiz?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('Exit'),
              ),
            ],
          ),
        );
      },
      child: Focus(
        focusNode: _focusNode,
        onKey: (node, event) {
          if (event.isKeyPressed(LogicalKeyboardKey.arrowRight) ||
              event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
            if (_answered && _currentQuestionIndex < _questions.length - 1) {
              _handleNextQuestion();
            }
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft) ||
              event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            if (_currentQuestionIndex > 0) {
              // Go to previous question (optional feature)
            }
            return KeyEventResult.handled;
          }
          // Number keys 1-4 to select answers
          if (!_answered) {
            final keyboardKeys = [
              LogicalKeyboardKey.digit1,
              LogicalKeyboardKey.digit2,
              LogicalKeyboardKey.digit3,
              LogicalKeyboardKey.digit4,
            ];
            for (
              int i = 0;
              i < currentQuestion.options.length && i < keyboardKeys.length;
              i++
            ) {
              if (event.isKeyPressed(keyboardKeys[i])) {
                _handleAnswer(i);
                return KeyEventResult.handled;
              }
            }
          }
          return KeyEventResult.ignored;
        },
        child: Scaffold(
          backgroundColor: AppDesign.bgPrimary,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  children: [
                    // Progress Bar
                    Padding(
                      padding: padding,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Q${_currentQuestionIndex + 1}/${_questions.length}',
                                style: AppDesign.label.copyWith(
                                  color: AppDesign.accentCyan,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Score: $_score',
                                style: AppDesign.label.copyWith(
                                  color: AppDesign.accentCyan,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Question Card
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: Padding(
                            padding: padding,
                            child: Column(
                              children: [
                                SizedBox(height: isDesktop ? 16 : 24),

                                // Question Container
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(AppDesign.spacingLg),
                                  decoration: AppDesign.cardDecoration(),
                                  child: Text(
                                    currentQuestion.question,
                                    textAlign: TextAlign.center,
                                    style: AppDesign.heading3.copyWith(
                                      height: 1.4,
                                    ),
                                  ),
                                ),

                                SizedBox(height: isDesktop ? 18 : 32),

                                // Options - Desktop Grid or Mobile List
                                Expanded(
                                  child: isDesktop
                                      ? GridView.builder(
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 2,
                                                childAspectRatio: 2.4,
                                                crossAxisSpacing: 12,
                                                mainAxisSpacing: 12,
                                              ),
                                          itemCount:
                                              currentQuestion.options.length,
                                          itemBuilder: (context, index) {
                                            return _buildOptionButton(
                                              option: currentQuestion
                                                  .options[index],
                                              index: index,
                                              optionLetter: String.fromCharCode(
                                                65 + index,
                                              ),
                                              isDesktop: isDesktop,
                                            );
                                          },
                                        )
                                      : ListView.builder(
                                          itemCount:
                                              currentQuestion.options.length,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 12,
                                              ),
                                              child: _buildOptionButton(
                                                option: currentQuestion
                                                    .options[index],
                                                index: index,
                                                optionLetter:
                                                    String.fromCharCode(
                                                      65 + index,
                                                    ),
                                                isDesktop: isDesktop,
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleNextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _answered = false;
      });
    } else {
      _finishQuiz();
    }
  }

  Widget _buildOptionButton({
    required String option,
    required int index,
    required String optionLetter,
    bool isDesktop = false,
  }) {
    final isSelected = _selectedAnswerIndex == index;
    final color = _getOptionColor(index);
    final isCorrect =
        index == _questions[_currentQuestionIndex].correctAnswerIndex;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleAnswer(index),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppDesign.radiusMd),
            border: Border.all(
              color: isSelected
                  ? (_answered && isCorrect
                        ? AppDesign.accentGreen
                        : AppDesign.accentAmber)
                  : Colors.white.withOpacity(0.3),
              width: isSelected ? 2.5 : 1,
            ),
            boxShadow: [...AppDesign.shadowMd],
          ),
          child: Row(
            children: [
              // Option Letter Circle
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _answered
                      ? (isCorrect
                            ? AppDesign.accentGreen
                            : (isSelected
                                  ? AppDesign.accentAmber
                                  : AppDesign.accentCyan))
                      : AppDesign.accentCyan,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: _answered && (isCorrect || isSelected)
                      ? Icon(
                          isCorrect ? Icons.check : Icons.close,
                          color: Colors.white,
                          size: 20,
                        )
                      : Text(
                          optionLetter,
                          style: AppDesign.label.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),

              // Option Text
              Expanded(
                child: Text(
                  option,
                  style: AppDesign.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                    color: _answered
                        ? (isCorrect || isSelected
                              ? Colors.white
                              : AppDesign.textMuted)
                        : AppDesign.textMuted,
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
