// lib/core/repositories/service_locator.dart
import 'package:get_it/get_it.dart';

// Repository interfaces
import 'quiz_repository.dart';
import 'auth_repository.dart';
import 'score_repository.dart';

// Local repository implementations (always available)
import 'impl/local_quiz_repository.dart';
import 'impl/local_auth_repository.dart';
import 'impl/local_score_repository.dart';

final getIt = GetIt.instance;

/// Initialize service locator with local repositories
/// Note: Firebase repositories removed since firebase_core is not compatible with Windows
/// Using Repository Pattern for future mobile backend support
Future<void> initializeServiceLocator() async {
  // Currently using local repositories for all platforms
  // Future: Can add platform detection to switch backends
  // if (Platform.isAndroid || Platform.isIOS) {
  //   _initializeFirebaseRepositories();
  // } else {
  _initializeLocalRepositories();
  // }
}

/// Setup local repositories (cross-platform)
void _initializeLocalRepositories() {
  getIt.registerSingleton<QuizRepository>(LocalQuizRepository());
  getIt.registerSingleton<AuthRepository>(LocalAuthRepository());
  getIt.registerSingleton<ScoreRepository>(LocalScoreRepository());

  print('✓ Local repositories registered');
}

// Convenience getters
QuizRepository get quizRepository => getIt<QuizRepository>();
AuthRepository get authRepository => getIt<AuthRepository>();
ScoreRepository get scoreRepository => getIt<ScoreRepository>();
