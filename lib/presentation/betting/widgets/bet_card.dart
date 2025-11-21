import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

/// Bet Card Widget
class BetCard extends StatelessWidget {
  final String eventTitle;
  final String teamName;
  final String? teamLogo;
  final int amount;
  final int potentialWin;
  final String status;
  final DateTime placedAt;

  const BetCard({
    super.key,
    required this.eventTitle,
    required this.teamName,
    this.teamLogo,
    required this.amount,
    required this.potentialWin,
    required this.status,
    required this.placedAt,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final statusText = _getStatusText();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    eventTitle,
                    style: AppTextStyles.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusText,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Team Info
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                  child: const Icon(Icons.sports, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  teamName,
                  style: AppTextStyles.bodyLarge,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Bet Details
            Row(
              children: [
                Expanded(
                  child: _buildInfoColumn('Bet Amount', '\$$amount'),
                ),
                Expanded(
                  child: _buildInfoColumn(
                    'Potential Win',
                    '\$$potentialWin',
                    color: AppColors.successColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, {Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelSmall,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.titleMedium.copyWith(color: color),
        ),
      ],
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case 'active':
        return AppColors.warningColor;
      case 'won':
        return AppColors.successColor;
      case 'lost':
        return AppColors.textSecondaryLight;
      case 'refunded':
        return AppColors.primaryColor;
      default:
        return AppColors.textSecondaryLight;
    }
  }

  String _getStatusText() {
    switch (status) {
      case 'active':
        return 'Active';
      case 'won':
        return 'Won';
      case 'lost':
        return 'No Loss';
      case 'refunded':
        return 'Refunded';
      default:
        return 'Unknown';
    }
  }
}

