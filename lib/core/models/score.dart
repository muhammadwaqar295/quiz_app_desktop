// lib/core/models/score.dart

// Hive TypeId 1 for QuizScore
class QuizScore {
  static const int hiveTypeId = 1;

  final String id;
  final String userId;
  final String userName;
  final int score;
  final int totalQuestions;
  final double percentage;
  final String category;
  final DateTime timestamp;
  final List<Map<String, dynamic>>? answers;

  QuizScore({
    required this.id,
    required this.userId,
    required this.userName,
    required this.score,
    required this.totalQuestions,
    required this.category,
    DateTime? timestamp,
    this.answers,
  }) : timestamp = timestamp ?? DateTime.now(),
       percentage = (score / totalQuestions) * 100;

  factory QuizScore.fromJson(Map<String, dynamic> json) {
    return QuizScore(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? 'User',
      score: json['score'] ?? 0,
      totalQuestions: json['totalQuestions'] ?? 0,
      category: json['category'] ?? 'General',
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      answers: json['answers'] != null
          ? List<Map<String, dynamic>>.from(json['answers'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'userName': userName,
    'score': score,
    'totalQuestions': totalQuestions,
    'percentage': percentage,
    'category': category,
    'timestamp': timestamp.toIso8601String(),
    'answers': answers,
  };
}
