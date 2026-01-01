// lib/core/repositories/score_repository.dart
import '../models/score.dart';

abstract class ScoreRepository {
  /// Save a quiz score
  Future<void> saveScore(QuizScore score);

  /// Get all scores for a user
  Future<List<QuizScore>> getUserScores(String userId);

  /// Get top scores globally
  Future<List<QuizScore>> getTopScores({int limit = 10});

  /// Get scores by category
  Future<List<QuizScore>> getScoresByCategory(String userId, String category);

  /// Get user's best score
  Future<QuizScore?> getBestScore(String userId);

  /// Get user's average score
  Future<double> getAverageScore(String userId);
}
