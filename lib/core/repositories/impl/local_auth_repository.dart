// lib/core/repositories/impl/local_auth_repository.dart
import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import '../auth_repository.dart';
import '../../models/user.dart';

class LocalAuthRepository implements AuthRepository {
  AppUser? _currentUser;
  Box<AppUser>? _userBox;
  final _authStateController = StreamController<AppUser?>.broadcast();

  LocalAuthRepository() {
    _initializeBox();
  }

  Future<void> _initializeBox() async {
    try {
      _userBox = await Hive.openBox<AppUser>('users');

      // Load current user if exists
      final savedUser = _userBox?.get('current_user');
      if (savedUser != null) {
        _currentUser = savedUser;
        _authStateController.add(_currentUser);
      }
    } catch (e) {
      print('Hive initialization error: $e');
    }
  }

  // Mock user database
  final Map<String, AppUser> _users = {
    'demo@example.com': AppUser(
      uid: 'demo_user_001',
      email: 'demo@example.com',
      displayName: 'Demo User',
      createdAt: DateTime.now().subtract(Duration(days: 30)),
    ),
  };

  // Stored passwords (for demo only - never do this in production!)
  final Map<String, String> _passwords = {'demo@example.com': 'password123'};

  @override
  AppUser? getCurrentUser() => _currentUser;

  @override
  Stream<AppUser?> get authStateChanges => _authStateController.stream;

  @override
  Future<AppUser> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Validate inputs
    if (email.isEmpty) {
      throw Exception('Email cannot be empty');
    }
    if (password.isEmpty) {
      throw Exception('Password cannot be empty');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    // Check if user already exists
    if (_users.containsKey(email)) {
      throw Exception(
        'Account already exists with this email. Please sign in instead.',
      );
    }

    try {
      // Create new user
      final newUser = AppUser(
        uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        displayName: displayName ?? email.split('@')[0],
        createdAt: DateTime.now(),
      );

      // Store user and password
      _users[email] = newUser;
      _passwords[email] = password;
      _currentUser = newUser;

      // Save to Hive for persistence (non-blocking)
      if (_userBox != null) {
        try {
          await _userBox!.put('current_user', newUser);
          print('✓ User saved to Hive successfully');
        } catch (e) {
          print('⚠ Warning: Error saving user to Hive: $e');
          // Continue anyway - user is still created in memory
        }
      }

      _authStateController.add(newUser);
      return newUser;
    } catch (e) {
      throw Exception('Sign up failed: ${e.toString()}');
    }
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Validate credentials
    if (!_users.containsKey(email)) {
      throw Exception('No account found with this email');
    }

    if (_passwords[email] != password) {
      throw Exception('Incorrect password');
    }

    _currentUser = _users[email];

    // Save to Hive for persistence (non-blocking)
    if (_currentUser != null) {
      _userBox?.put('current_user', _currentUser!).catchError((e) {
        print('Error saving user to Hive: $e');
      });
    }
    _authStateController.add(_currentUser);
    return _currentUser!;
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;

    // Remove from Hive (non-blocking)
    _userBox?.delete('current_user').catchError((e) {
      print('Error deleting user from Hive: $e');
    });
    _authStateController.add(null);
  }

  @override
  bool isLoggedIn() => _currentUser != null;

  @override
  Future<AppUser?> getUserById(String uid) async {
    for (var user in _users.values) {
      if (user.uid == uid) {
        return user;
      }
    }
    return null;
  }
}
