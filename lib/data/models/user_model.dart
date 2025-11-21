import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';

/// User Model
/// Data layer representation of a user (maps to/from Firestore)
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.displayName,
    super.photoUrl,
    required super.credits,
    required super.totalEarnings,
    required super.totalBets,
    required super.totalWins,
    required super.followingTeams,
    required super.unlockedAchievements,
    required super.createdAt,
    required super.lastBonusClaim,
    required super.notificationsEnabled,
  });

  /// Create UserModel from Entity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      displayName: entity.displayName,
      photoUrl: entity.photoUrl,
      credits: entity.credits,
      totalEarnings: entity.totalEarnings,
      totalBets: entity.totalBets,
      totalWins: entity.totalWins,
      followingTeams: entity.followingTeams,
      unlockedAchievements: entity.unlockedAchievements,
      createdAt: entity.createdAt,
      lastBonusClaim: entity.lastBonusClaim,
      notificationsEnabled: entity.notificationsEnabled,
    );
  }

  /// Create UserModel from Firestore DocumentSnapshot
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      photoUrl: data['photoUrl'],
      credits: data['credits'] ?? 0,
      totalEarnings: data['totalEarnings'] ?? 0,
      totalBets: data['totalBets'] ?? 0,
      totalWins: data['totalWins'] ?? 0,
      followingTeams: List<String>.from(data['followingTeams'] ?? []),
      unlockedAchievements: List<String>.from(data['unlockedAchievements'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastBonusClaim: (data['lastBonusClaim'] as Timestamp).toDate(),
      notificationsEnabled: data['notificationsEnabled'] ?? true,
    );
  }

  /// Convert UserModel to Firestore Map
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'credits': credits,
      'totalEarnings': totalEarnings,
      'totalBets': totalBets,
      'totalWins': totalWins,
      'followingTeams': followingTeams,
      'unlockedAchievements': unlockedAchievements,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastBonusClaim': Timestamp.fromDate(lastBonusClaim),
      'notificationsEnabled': notificationsEnabled,
    };
  }

  /// Create a copy with updated fields
  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    int? credits,
    int? totalEarnings,
    int? totalBets,
    int? totalWins,
    List<String>? followingTeams,
    List<String>? unlockedAchievements,
    DateTime? createdAt,
    DateTime? lastBonusClaim,
    bool? notificationsEnabled,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      credits: credits ?? this.credits,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      totalBets: totalBets ?? this.totalBets,
      totalWins: totalWins ?? this.totalWins,
      followingTeams: followingTeams ?? this.followingTeams,
      unlockedAchievements: unlockedAchievements ?? this.unlockedAchievements,
      createdAt: createdAt ?? this.createdAt,
      lastBonusClaim: lastBonusClaim ?? this.lastBonusClaim,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

