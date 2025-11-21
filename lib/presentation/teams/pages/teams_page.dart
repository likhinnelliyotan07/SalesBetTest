import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

/// Teams Page
class TeamsPage extends StatefulWidget {
  const TeamsPage({super.key});

  @override
  State<TeamsPage> createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    AppStrings.teams,
                    style: AppTextStyles.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  // Search Bar
                  TextField(
                    decoration: InputDecoration(
                      hintText: AppStrings.searchTeams,
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tabs
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: AppStrings.allTeams),
                Tab(text: AppStrings.myTeams),
                Tab(text: AppStrings.topTeams),
              ],
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildTeamsList(),
                  _buildTeamsList(),
                  _buildTeamsList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.teamColors[index % AppColors.teamColors.length]
                  .withOpacity(0.2),
              child: Icon(
                Icons.sports,
                color: AppColors.teamColors[index % AppColors.teamColors.length],
              ),
            ),
            title: Text(
              'Team ${index + 1}',
              style: AppTextStyles.titleMedium,
            ),
            subtitle: Text(
              '${100 + index * 10} followers • Win Rate: ${80 - index * 2}%',
              style: AppTextStyles.bodySmall,
            ),
            trailing: ElevatedButton(
              onPressed: () {},
              child: const Text(AppStrings.follow),
            ),
          ),
        );
      },
    );
  }
}

