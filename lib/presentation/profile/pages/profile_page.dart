import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/gradient_container.dart';
import '../../../config/dependency_injection.dart';

/// Profile Page
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Profile Picture
                    GradientContainer(
                      borderRadius: BorderRadius.circular(60),
                      padding: const EdgeInsets.all(4),
                      child: CircleAvatar(
                        radius: 56,
                        backgroundColor: Theme.of(context).cardTheme.color,
                        child: const Icon(Icons.person, size: 60),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'User Name',
                      style: AppTextStyles.headlineMedium,
                    ),
                    Text(
                      'user@email.com',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),

              // Stats Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                '1,000',
                                style: AppTextStyles.titleLarge.copyWith(
                                  color: AppColors.successColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppStrings.credits,
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                '0',
                                style: AppTextStyles.titleLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppStrings.totalBets,
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                '0%',
                                style: AppTextStyles.titleLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppStrings.winRate,
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Settings List
              _buildSettingsSection(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            AppStrings.accountSettings,
            style: AppTextStyles.titleMedium,
          ),
        ),
        _buildSettingsTile(
          context,
          icon: Icons.edit,
          title: AppStrings.editProfile,
          onTap: () {},
        ),
        _buildSettingsTile(
          context,
          icon: Icons.account_balance_wallet,
          title: AppStrings.wallet,
          onTap: () {},
        ),
        _buildSettingsTile(
          context,
          icon: Icons.emoji_events,
          title: AppStrings.achievements,
          onTap: () {},
        ),
        BlocBuilder<ThemeCubit, ThemeMode>(
          bloc: getIt<ThemeCubit>(),
          builder: (context, themeMode) {
            return _buildSettingsTile(
              context,
              icon: themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
              title: themeMode == ThemeMode.dark
                  ? AppStrings.lightMode
                  : AppStrings.darkMode,
              trailing: Switch(
                value: themeMode == ThemeMode.dark,
                onChanged: (_) {
                  getIt<ThemeCubit>().toggleTheme();
                },
              ),
              onTap: () {
                getIt<ThemeCubit>().toggleTheme();
              },
            );
          },
        ),
        _buildSettingsTile(
          context,
          icon: Icons.notifications_outlined,
          title: AppStrings.notifications,
          onTap: () {},
        ),
        _buildSettingsTile(
          context,
          icon: Icons.help_outline,
          title: AppStrings.helpSupport,
          onTap: () {},
        ),
        _buildSettingsTile(
          context,
          icon: Icons.info_outline,
          title: AppStrings.about,
          onTap: () {},
        ),
        _buildSettingsTile(
          context,
          icon: Icons.logout,
          title: AppStrings.logout,
          iconColor: AppColors.errorColor,
          onTap: () {
            // TODO: Implement logout
          },
        ),
      ],
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    Color? iconColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: AppTextStyles.bodyLarge),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

