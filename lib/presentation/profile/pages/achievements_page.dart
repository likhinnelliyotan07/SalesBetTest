import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

/// Achievements Page
class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = _getSampleAchievements();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.achievements),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return _buildAchievementCard(context, achievement);
        },
      ),
    );
  }

  Widget _buildAchievementCard(
    BuildContext context,
    Map<String, dynamic> achievement,
  ) {
    final isUnlocked = achievement['isUnlocked'] as bool;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: isUnlocked
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primaryColor.withOpacity(0.1),
                    AppColors.successColor.withOpacity(0.1),
                  ],
                )
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUnlocked
                      ? AppColors.successColor.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.2),
                ),
                child: Icon(
                  achievement['icon'] as IconData,
                  size: 32,
                  color: isUnlocked ? AppColors.successColor : Colors.grey,
                ),
              ),

              const SizedBox(width: 16),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            achievement['title'] as String,
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        if (isUnlocked)
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.successColor,
                            size: 20,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      achievement['description'] as String,
                      style: AppTextStyles.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.stars,
                          size: 16,
                          color: AppColors.warningColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${achievement['reward']} credits reward',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.warningColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getSampleAchievements() {
    return [
      {
        'title': 'First Bet',
        'description': 'Place your first bet',
        'icon': Icons.play_circle_outline,
        'reward': 50,
        'isUnlocked': true,
      },
      {
        'title': 'First Win',
        'description': 'Win your first bet',
        'icon': Icons.emoji_events,
        'reward': 100,
        'isUnlocked': true,
      },
      {
        'title': 'Big Winner',
        'description': 'Win 10 bets in total',
        'icon': Icons.military_tech,
        'reward': 500,
        'isUnlocked': false,
      },
      {
        'title': 'Loyal Fan',
        'description': 'Follow 5 teams',
        'icon': Icons.favorite,
        'reward': 100,
        'isUnlocked': false,
      },
      {
        'title': 'Social Butterfly',
        'description': 'Send 50 chat messages',
        'icon': Icons.chat_bubble_outline,
        'reward': 200,
        'isUnlocked': false,
      },
      {
        'title': 'Streak Master',
        'description': 'Win 5 bets in a row',
        'icon': Icons.whatshot,
        'reward': 1000,
        'isUnlocked': false,
      },
      {
        'title': 'Early Bird',
        'description': 'Place a bet on an upcoming event',
        'icon': Icons.access_time,
        'reward': 50,
        'isUnlocked': false,
      },
      {
        'title': 'Live Enthusiast',
        'description': 'Watch 10 live events',
        'icon': Icons.live_tv,
        'reward': 250,
        'isUnlocked': false,
      },
    ];
  }
}

