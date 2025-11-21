import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../entities/user_entity.dart';

/// Authentication Repository Interface
/// Defines contracts for authentication operations
abstract class AuthRepository {
  /// Get current user stream
  Stream<firebase_auth.User?> get authStateChanges;

  /// Get current user
  firebase_auth.User? get currentUser;

  /// Sign in with email and password
  Future<UserEntity> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<UserEntity> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  });

  /// Sign in with Google
  Future<UserEntity> signInWithGoogle();

  /// Sign out
  Future<void> signOut();

  /// Reset password
  Future<void> resetPassword(String email);

  /// Delete account
  Future<void> deleteAccount();
}

