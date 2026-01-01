import 'package:flutter/material.dart';
import '../constants/design_system.dart';

import 'main_navigation_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getPerformanceMessage() {
    final percentage = (widget.score / widget.totalQuestions) * 100;

    if (percentage >= 90) {
      return 'Outstanding! 🎉';
    } else if (percentage >= 70) {
      return 'Great Job! 👏';
    } else if (percentage >= 50) {
      return 'Good Effort! 👍';
    } else {
      return 'Keep Practicing! 💪';
    }
  }

  Color _getScoreColor() {
    final percentage = (widget.score / widget.totalQuestions) * 100;

    if (percentage >= 70) {
      return AppDesign.accentGreen;
    } else if (percentage >= 50) {
      return AppDesign.accentAmber;
    } else {
      return AppDesign.accentAmber;
    }
  }

  @override
  Widget build(BuildContext context) {
    final percentage = ((widget.score / widget.totalQuestions) * 100).toInt();

    return Scaffold(
      backgroundColor: AppDesign.bgPrimary,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDesign.spacingXl,
                    vertical: AppDesign.spacingXxl,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: AppDesign.spacingLg),
                      // Trophy Icon
                      ScaleTransition(
                        scale: _scaleAnimation,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [...AppDesign.shadowMd],
                          ),
                          child: Icon(
                            Icons.emoji_events,
                            size: 56,
                            color: _getScoreColor(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Performance Message
                      Text(
                        _getPerformanceMessage(),
                        style: AppDesign.heading2.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 24),

                      // Score Card
                      Container(
                        padding: EdgeInsets.all(AppDesign.spacingXl),
                        decoration: AppDesign.cardDecoration(),
                        child: Column(
                          children: [
                            Text(
                              'Your Score',
                              style: AppDesign.label.copyWith(
                                color: AppDesign.textGrey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Large Score Display
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${widget.score}',
                                  style: AppDesign.heading1.copyWith(
                                    color: _getScoreColor(),
                                    height: 1,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 6.0),
                                  child: Text(
                                    '/${widget.totalQuestions}',
                                    style: AppDesign.heading3.copyWith(
                                      color: AppDesign.textGrey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Percentage
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppDesign.spacingLg,
                                vertical: AppDesign.spacingSm,
                              ),
                              decoration: BoxDecoration(
                                color: _getScoreColor().withOpacity(0.1),
                                borderRadius: BorderRadius.circular(
                                  AppDesign.radiusXl,
                                ),
                              ),
                              child: Text(
                                '$percentage% Correct',
                                style: AppDesign.label.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: _getScoreColor(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Retry Button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const QuizScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppDesign.accentCyan,
                            elevation: 4,
                            shadowColor: Colors.black.withOpacity(0.2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppDesign.radiusMd,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.refresh, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                'Try Again',
                                style: AppDesign.label.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Home Button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const MainNavigationScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(
                              color: Colors.white,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.home, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                'Back to Home',
                                style: AppDesign.label.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppDesign.spacingXxl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
