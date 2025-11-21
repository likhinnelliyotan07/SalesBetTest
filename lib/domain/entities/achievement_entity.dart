import 'package:equatable/equatable.dart';

/// Achievement Entity
/// Domain layer representation of an achievement/badge
class AchievementEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final String type;
  final int requiredCount;
  final int rewardCredits;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  const AchievementEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.type,
    required this.requiredCount,
    required this.rewardCredits,
    required this.isUnlocked,
    this.unlockedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        iconUrl,
        type,
        requiredCount,
        rewardCredits,
        isUnlocked,
        unlockedAt,
      ];
}

