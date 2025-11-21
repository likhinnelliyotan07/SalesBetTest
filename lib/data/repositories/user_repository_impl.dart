import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../models/user_model.dart';

/// User Repository Implementation
class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firestore;

  UserRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<UserEntity> getUserById(String userId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (!doc.exists) {
        throw Exception('User not found');
      }

      return UserModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }

  @override
  Stream<UserEntity> getUserStream(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .snapshots()
        .map((doc) => UserModel.fromFirestore(doc));
  }

  @override
  Future<void> createUser(UserEntity user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(user.id)
          .set(userModel.toFirestore());
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<void> updateUser(UserEntity user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(user.id)
          .update(userModel.toFirestore());
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<void> updateCredits(String userId, int amount) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
        'credits': FieldValue.increment(amount),
        if (amount > 0) 'totalEarnings': FieldValue.increment(amount),
      });
    } catch (e) {
      throw Exception('Failed to update credits: $e');
    }
  }

  @override
  Future<void> toggleFollowTeam(String userId, String teamId) async {
    try {
      final userDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      final user = UserModel.fromFirestore(userDoc);
      final following = List<String>.from(user.followingTeams);

      if (following.contains(teamId)) {
        following.remove(teamId);
        // Decrement team followers
        await _firestore
            .collection(AppConstants.teamsCollection)
            .doc(teamId)
            .update({'followers': FieldValue.increment(-1)});
      } else {
        following.add(teamId);
        // Increment team followers
        await _firestore
            .collection(AppConstants.teamsCollection)
            .doc(teamId)
            .update({'followers': FieldValue.increment(1)});
      }

      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({'followingTeams': following});
    } catch (e) {
      throw Exception('Failed to toggle follow team: $e');
    }
  }

  @override
  Future<void> claimDailyBonus(String userId) async {
    try {
      final now = DateTime.now();
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
        'credits': FieldValue.increment(AppConstants.dailyBonusCredits),
        'lastBonusClaim': Timestamp.fromDate(now),
      });
    } catch (e) {
      throw Exception('Failed to claim daily bonus: $e');
    }
  }

  @override
  Future<void> unlockAchievement(String userId, String achievementId) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
        'unlockedAchievements': FieldValue.arrayUnion([achievementId]),
      });
    } catch (e) {
      throw Exception('Failed to unlock achievement: $e');
    }
  }

  @override
  Future<void> updateProfile({
    required String userId,
    String? displayName,
    String? photoUrl,
  }) async {
    try {
      final updates = <String, dynamic>{};
      if (displayName != null) updates['displayName'] = displayName;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;

      if (updates.isNotEmpty) {
        await _firestore
            .collection(AppConstants.usersCollection)
            .doc(userId)
            .update(updates);
      }
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }
}

