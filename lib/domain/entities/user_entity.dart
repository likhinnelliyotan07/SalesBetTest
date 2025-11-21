import 'package:equatable/equatable.dart';

/// User Entity
/// Domain layer representation of a user
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final int credits;
  final int totalEarnings;
  final int totalBets;
  final int totalWins;
  final List<String> followingTeams;
  final List<String> unlockedAchievements;
  final DateTime createdAt;
  final DateTime lastBonusClaim;
  final bool notificationsEnabled;

  const UserEntity({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    required this.credits,
    required this.totalEarnings,
    required this.totalBets,
    required this.totalWins,
    required this.followingTeams,
    required this.unlockedAchievements,
    required this.createdAt,
    required this.lastBonusClaim,
    required this.notificationsEnabled,
  });

  double get winRate => totalBets > 0 ? (totalWins / totalBets) * 100 : 0.0;

  @override
  List<Object?> get props => [
        id,
        email,
        displayName,
        photoUrl,
        credits,
        totalEarnings,
        totalBets,
        totalWins,
        followingTeams,
        unlockedAchievements,
        createdAt,
        lastBonusClaim,
        notificationsEnabled,
      ];
}

