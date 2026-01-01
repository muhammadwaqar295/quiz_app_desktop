// lib/core/repositories/impl/local_score_repository.dart
import 'package:hive_flutter/hive_flutter.dart';
import '../score_repository.dart';
import '../../models/score.dart';

class LocalScoreRepository implements ScoreRepository {
  Box<QuizScore>? _scoresBox;

  LocalScoreRepository() {
    _initializeBox();
  }

  Future<void> _initializeBox() async {
    try {
      _scoresBox = await Hive.openBox<QuizScore>('scores');
    } catch (e) {
      print('Hive scores box initialization error: $e');
    }
  }

  @override
  Future<void> saveScore(QuizScore score) async {
    // Save to Hive with unique key
    _scoresBox?.add(score).catchError((e) {
      print('Error saving score to Hive: $e');
      return -1;
    });
  }

  @override
  Future<List<QuizScore>> getUserScores(String userId) async {
    final scores =
        _scoresBox?.values.where((s) => s.userId == userId).toList() ?? [];
    scores.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return scores;
  }

  @override
  Future<List<QuizScore>> getTopScores({int limit = 10}) async {
    final scores = _scoresBox?.values.toList() ?? [];
    final grouped = <String, QuizScore>{};
    for (var score in scores) {
      final key = score.userId;
      if (!grouped.containsKey(key)) {
        grouped[key] = score;
      } else if (score.percentage > grouped[key]!.percentage) {
        grouped[key] = score;
      }
    }

    final result = grouped.values.toList()
      ..sort((a, b) => b.percentage.compareTo(a.percentage));
    return result.take(limit).toList();
  }

  @override
  Future<List<QuizScore>> getScoresByCategory(
    String userId,
    String category,
  ) async {
    final scores =
        _scoresBox?.values
            .where((s) => s.userId == userId && s.category == category)
            .toList() ??
        [];
    scores.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return scores;
  }

  @override
  Future<QuizScore?> getBestScore(String userId) async {
    final userScores = await getUserScores(userId);
    if (userScores.isEmpty) return null;
    return userScores.reduce(
      (current, next) => current.percentage > next.percentage ? current : next,
    );
  }

  @override
  Future<double> getAverageScore(String userId) async {
    final userScores = await getUserScores(userId);
    if (userScores.isEmpty) return 0.0;
    return userScores.fold<double>(0, (sum, score) => sum + score.percentage) /
        userScores.length;
  }
}
