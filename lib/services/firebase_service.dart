import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Converts Firebase authentication exceptions to user-friendly error messages
  static String _getFriendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'The email address format is invalid. Please check and try again.';
      case 'user-disabled':
        return 'This user account has been disabled. Please contact support.';
      case 'user-not-found':
        return 'No account found with this email address. Please sign up first.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account with this email already exists. Please log in or use a different email.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled. Please try again later.';
      case 'weak-password':
        return 'Password is too weak. Use at least 8 characters with uppercase, lowercase, and numbers.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection and try again.';
      case 'too-many-requests':
        return 'Too many login attempts. Please try again later.';
      case 'invalid-credential':
        return 'Invalid credentials. Please check your email and password.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  /// Converts Firestore exceptions to user-friendly error messages
  static String _getFriendlyFirestoreError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return 'You don\'t have permission to perform this action.';
      case 'not-found':
        return 'The requested data was not found.';
      case 'already-exists':
        return 'This item already exists.';
      case 'failed-precondition':
        return 'The operation failed. Please try again.';
      case 'aborted':
        return 'The operation was cancelled. Please try again.';
      case 'out-of-range':
        return 'The value is out of range.';
      case 'unavailable':
        return 'Service temporarily unavailable. Please try again later.';
      case 'data-loss':
        return 'Data loss occurred. Please contact support.';
      case 'unauthenticated':
        return 'Please log in to continue.';
      case 'invalid-argument':
        return 'Invalid input provided. Please check and try again.';
      case 'network-error':
        return 'Network error. Please check your internet connection.';
      default:
        return e.message ?? 'An error occurred. Please try again.';
    }
  }

  /// Sanitizes and validates user input before saving to Firestore
  static String _sanitizeInput(String input) {
    // Trim whitespace
    String sanitized = input.trim();

    // Remove null characters
    sanitized = sanitized.replaceAll('\x00', '');

    // Limit length
    if (sanitized.length > 255) {
      sanitized = sanitized.substring(0, 255);
    }

    return sanitized;
  }

  // Authentication - Sign Up
  Future<UserCredential?> signUp(
    String email,
    String password,
    String name,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Sanitize name before saving
      final sanitizedName = _sanitizeInput(name);

      // Create user document in Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email.trim(),
        'displayName': sanitizedName,
        'createdAt': Timestamp.now(),
        'totalQuizzes': 0,
        'highestScore': 0,
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(_getFriendlyAuthError(e));
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception(
        'An unexpected error occurred during sign up. Please try again.',
      );
    }
  }

  // Authentication - Login
  Future<UserCredential?> login(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_getFriendlyAuthError(e));
    } catch (e) {
      throw Exception(
        'An unexpected error occurred during login. Please try again.',
      );
    }
  }

  // Authentication - Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Get Current User
  User? getCurrentUser() => _auth.currentUser;

  // Quiz Questions - Get by Category
  Future<List<Map<String, dynamic>>> getQuestionsByCategory(
    String category,
  ) async {
    try {
      final snapshot = await _firestore
          .collection('questions')
          .where('category', isEqualTo: category)
          .get();

      if (snapshot.docs.isEmpty) {
        throw Exception('No questions found for this category');
      }

      return snapshot.docs.map((doc) => {'id': doc.id, ...doc.data()}).toList();
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception('Failed to fetch questions. Please try again.');
    }
  }

  // Quiz Questions - Get All
  Future<List<Map<String, dynamic>>> getAllQuestions() async {
    try {
      final snapshot = await _firestore.collection('questions').get();

      if (snapshot.docs.isEmpty) {
        throw Exception(
          'No questions available right now. Please try again later.',
        );
      }

      return snapshot.docs
          .map(
            (doc) => {
              'id': doc.id,
              'question': doc.data()['question'] ?? '',
              'options': List<String>.from(doc.data()['options'] ?? []),
              'correctAnswerIndex': doc.data()['correctAnswerIndex'] ?? 0,
              ...doc.data(),
            },
          )
          .toList();
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception(
        'Failed to load questions. Please check your connection and try again.',
      );
    }
  }

  // Save Score
  Future<void> saveScore({
    required String userId,
    required String userName,
    required int score,
    required int totalQuestions,
    required String category,
    required List<Map<String, dynamic>> answers,
  }) async {
    try {
      await _firestore.collection('scores').add({
        'userId': userId,
        'userName': _sanitizeInput(userName),
        'score': score,
        'totalQuestions': totalQuestions,
        'percentage': ((score / totalQuestions) * 100).round(),
        'category': _sanitizeInput(category),
        'timestamp': Timestamp.now(),
        'answers': answers,
      });

      // Update user's highest score and quiz count
      final userDoc = await _firestore.collection('users').doc(userId).get();
      final currentHighest = userDoc.data()?['highestScore'] ?? 0;
      final totalQuizzes = userDoc.data()?['totalQuizzes'] ?? 0;

      await _firestore.collection('users').doc(userId).update({
        'highestScore': score > currentHighest ? score : currentHighest,
        'totalQuizzes': totalQuizzes + 1,
      });
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception('Failed to save your score. Please try again.');
    }
  }

  // Get Leaderboard
  Future<List<Map<String, dynamic>>> getLeaderboard() async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .orderBy('highestScore', descending: true)
          .limit(10)
          .get();

      if (snapshot.docs.isEmpty) {
        return [];
      }

      return snapshot.docs
          .asMap()
          .entries
          .map(
            (entry) => {
              'rank': entry.key + 1,
              'displayName': entry.value.data()['displayName'] ?? 'Unknown',
              'highestScore': entry.value.data()['highestScore'] ?? 0,
              ...entry.value.data(),
            },
          )
          .toList();
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception('Failed to load leaderboard. Please try again.');
    }
  }

  // Get User Stats
  Future<Map<String, dynamic>?> getUserStats(String userId) async {
    try {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      return userDoc.data();
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception('Failed to load your stats. Please try again.');
    }
  }

  // Get User Scores History
  Future<List<Map<String, dynamic>>> getUserScoresHistory(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('scores')
          .where('userId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .get();

      return snapshot.docs.map((doc) => {'id': doc.id, ...doc.data()}).toList();
    } on FirebaseException catch (e) {
      throw Exception(_getFriendlyFirestoreError(e));
    } catch (e) {
      throw Exception('Failed to load your quiz history. Please try again.');
    }
  }
}
