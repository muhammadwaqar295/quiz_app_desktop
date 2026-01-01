// lib/core/repositories/auth_repository.dart
import '../models/user.dart';

abstract class AuthRepository {
  /// Get currently logged-in user
  AppUser? getCurrentUser();

  /// Stream of current user
  Stream<AppUser?> get authStateChanges;

  /// Sign up with email and password
  Future<AppUser> signUp({
    required String email,
    required String password,
    String? displayName,
  });

  /// Sign in with email and password
  Future<AppUser> signIn({required String email, required String password});

  /// Sign out current user
  Future<void> signOut();

  /// Check if user is logged in
  bool isLoggedIn();

  /// Get user by UID
  Future<AppUser?> getUserById(String uid);
}
