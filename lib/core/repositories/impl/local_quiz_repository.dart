// lib/core/repositories/impl/local_quiz_repository.dart
import 'dart:convert';
import 'package:flutter/services.dart';
import '../quiz_repository.dart';
import '../../models/quiz_question.dart';

class LocalQuizRepository implements QuizRepository {
  static const String questionsPath = 'assets/data/questions.json';
  List<QuizQuestion>? _cachedQuestions;

  @override
  Future<List<QuizQuestion>> getAllQuestions() async {
    // Return cached if available
    if (_cachedQuestions != null) {
      return _cachedQuestions!;
    }

    try {
      final jsonString = await rootBundle.loadString(questionsPath);
      final jsonData = jsonDecode(jsonString) as List;
      _cachedQuestions = jsonData
          .map((q) => QuizQuestion.fromJson(q as Map<String, dynamic>))
          .toList();
      return _cachedQuestions!;
    } catch (e) {
      print('Error loading questions: $e');
      // Return demo data as fallback
      return _getDemoQuestions();
    }
  }

  @override
  Future<List<QuizQuestion>> getQuestionsByCategory(String category) async {
    final allQuestions = await getAllQuestions();
    return allQuestions
        .where((q) => q.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<QuizQuestion?> getQuestionById(String id) async {
    final allQuestions = await getAllQuestions();
    try {
      return allQuestions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<String>> getCategories() async {
    final allQuestions = await getAllQuestions();
    final categories = <String>{};
    for (var q in allQuestions) {
      categories.add(q.category);
    }
    return categories.toList()..sort();
  }

  /// Demo questions for when JSON file is not available
  List<QuizQuestion> _getDemoQuestions() {
    return [
      QuizQuestion(
        id: '1',
        question: 'What is the capital of France?',
        options: ['London', 'Berlin', 'Paris', 'Madrid'],
        correctAnswerIndex: 2,
        category: 'Geography',
      ),
      QuizQuestion(
        id: '2',
        question: 'Which planet is known as the Red Planet?',
        options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
        correctAnswerIndex: 1,
        category: 'Science',
      ),
      QuizQuestion(
        id: '3',
        question: 'What is 2 + 2?',
        options: ['3', '4', '5', '6'],
        correctAnswerIndex: 1,
        category: 'Mathematics',
      ),
      QuizQuestion(
        id: '4',
        question: 'Who wrote Romeo and Juliet?',
        options: [
          'Jane Austen',
          'Mark Twain',
          'William Shakespeare',
          'Charles Dickens',
        ],
        correctAnswerIndex: 2,
        category: 'Literature',
      ),
      QuizQuestion(
        id: '5',
        question: 'What is the smallest country in the world?',
        options: ['Monaco', 'San Marino', 'Vatican City', 'Liechtenstein'],
        correctAnswerIndex: 2,
        category: 'Geography',
      ),
    ];
  }
}
