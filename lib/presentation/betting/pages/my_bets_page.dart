import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../widgets/bet_card.dart';

/// My Bets Page
class MyBetsPage extends StatefulWidget {
  const MyBetsPage({super.key});

  @override
  State<MyBetsPage> createState() => _MyBetsPageState();
}

class _MyBetsPageState extends State<MyBetsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.yourBets),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: AppStrings.activeBets),
            Tab(text: AppStrings.betHistory),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBetsList(isActive: true),
          _buildBetsList(isActive: false),
        ],
      ),
    );
  }

  Widget _buildBetsList({required bool isActive}) {
    // Sample data
    final bets = List.generate(
      isActive ? 2 : 5,
      (index) => {
        'eventTitle': 'Team A vs Team B',
        'teamName': 'Team ${index % 2 == 0 ? 'A' : 'B'}',
        'amount': 100 + index * 50,
        'potentialWin': (100 + index * 50) * 2,
        'status': isActive ? 'active' : (index % 3 == 0 ? 'won' : 'lost'),
        'placedAt': DateTime.now().subtract(Duration(hours: index)),
      },
    );

    if (bets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.sports,
              size: 80,
              color: Theme.of(context).disabledColor,
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.noBetsYet,
              style: AppTextStyles.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Place your first bet to get started!',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bets.length,
      itemBuilder: (context, index) {
        final bet = bets[index];
        return BetCard(
          eventTitle: bet['eventTitle'] as String,
          teamName: bet['teamName'] as String,
          amount: bet['amount'] as int,
          potentialWin: bet['potentialWin'] as int,
          status: bet['status'] as String,
          placedAt: bet['placedAt'] as DateTime,
        );
      },
    );
  }
}

