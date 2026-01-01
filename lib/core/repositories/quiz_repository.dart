// lib/core/repositories/quiz_repository.dart
import '../models/quiz_question.dart';

abstract class QuizRepository {
  /// Get all quiz questions
  Future<List<QuizQuestion>> getAllQuestions();

  /// Get questions by category
  Future<List<QuizQuestion>> getQuestionsByCategory(String category);

  /// Get a single question by ID
  Future<QuizQuestion?> getQuestionById(String id);

  /// Get available categories
  Future<List<String>> getCategories();
}
