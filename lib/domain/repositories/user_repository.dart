import '../entities/user_entity.dart';

/// User Repository Interface
/// Defines contracts for user data operations
abstract class UserRepository {
  /// Get user by ID
  Future<UserEntity> getUserById(String userId);

  /// Get user stream
  Stream<UserEntity> getUserStream(String userId);

  /// Create user
  Future<void> createUser(UserEntity user);

  /// Update user
  Future<void> updateUser(UserEntity user);

  /// Update user credits
  Future<void> updateCredits(String userId, int amount);

  /// Follow/Unfollow team
  Future<void> toggleFollowTeam(String userId, String teamId);

  /// Claim daily bonus
  Future<void> claimDailyBonus(String userId);

  /// Unlock achievement
  Future<void> unlockAchievement(String userId, String achievementId);

  /// Update profile
  Future<void> updateProfile({
    required String userId,
    String? displayName,
    String? photoUrl,
  });
}

