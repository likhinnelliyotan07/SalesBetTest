import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/gradient_container.dart';

/// Place Bet Page
class PlaceBetPage extends StatefulWidget {
  final String eventId;
  final String eventTitle;
  final String teamId;
  final String teamName;
  final String? teamLogo;
  final double odds;

  const PlaceBetPage({
    super.key,
    required this.eventId,
    required this.eventTitle,
    required this.teamId,
    required this.teamName,
    this.teamLogo,
    this.odds = 2.0,
  });

  @override
  State<PlaceBetPage> createState() => _PlaceBetPageState();
}

class _PlaceBetPageState extends State<PlaceBetPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _amountController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  
  int _betAmount = 0;
  int _potentialWin = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.mediumAnimation,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _amountController.addListener(_updatePotentialWin);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _updatePotentialWin() {
    final amount = int.tryParse(_amountController.text) ?? 0;
    setState(() {
      _betAmount = amount;
      _potentialWin = (amount * widget.odds).round();
    });
    
    if (amount > 0) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _setQuickAmount(int amount) {
    _amountController.text = amount.toString();
    _updatePotentialWin();
  }

  Future<void> _placeBet() async {
    if (_betAmount < AppConstants.minBetAmount) {
      _showSnackBar('Minimum bet is ${AppConstants.minBetAmount} credits');
      return;
    }
    
    if (_betAmount > AppConstants.maxBetAmount) {
      _showSnackBar('Maximum bet is ${AppConstants.maxBetAmount} credits');
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      
      // Show success dialog
      _showSuccessDialog();
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: AppColors.successColor,
              size: 80,
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.betPlaced,
              style: AppTextStyles.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Good luck! 🍀',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'View My Bets',
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.placeBetTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Event Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      widget.eventTitle,
                      style: AppTextStyles.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                          child: const Icon(Icons.sports, size: 32),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.teamName,
                              style: AppTextStyles.titleMedium,
                            ),
                            Text(
                              'Odds: ${widget.odds.toStringAsFixed(2)}x',
                              style: AppTextStyles.odds.copyWith(
                                color: AppColors.successColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // No-Loss Guarantee Banner
            GradientContainer(
              colors: AppColors.successGradient,
              borderRadius: BorderRadius.circular(16),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.noLossMechanic,
                          style: AppTextStyles.titleMedium.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.noLossDescription,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Bet Amount Input
            Text(
              AppStrings.betAmount,
              style: AppTextStyles.titleMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: AppTextStyles.betAmount,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '0',
                prefixText: '\$ ',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _amountController.clear();
                    _updatePotentialWin();
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Quick Amount Buttons
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _buildQuickAmountChip(10),
                _buildQuickAmountChip(50),
                _buildQuickAmountChip(100),
                _buildQuickAmountChip(250),
                _buildQuickAmountChip(500),
              ],
            ),

            const SizedBox(height: 32),

            // Potential Win Display
            ScaleTransition(
              scale: _scaleAnimation,
              child: Card(
                color: AppColors.successColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.potentialWin,
                        style: AppTextStyles.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '\$ $_potentialWin',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: AppColors.successColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'If you lose, you keep your \$ $_betAmount',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Place Bet Button
            CustomButton(
              text: AppStrings.confirmBet,
              onPressed: _betAmount >= AppConstants.minBetAmount && !_isLoading
                  ? _placeBet
                  : null,
              isLoading: _isLoading,
              width: double.infinity,
              height: 60,
            ),

            const SizedBox(height: 16),

            // Info Text
            Text(
              'Min: \$${AppConstants.minBetAmount} • Max: \$${AppConstants.maxBetAmount}',
              style: AppTextStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAmountChip(int amount) {
    final isSelected = _betAmount == amount;
    
    return GestureDetector(
      onTap: () => _setQuickAmount(amount),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : AppColors.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.primaryColor.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Text(
          '\$$amount',
          style: AppTextStyles.labelLarge.copyWith(
            color: isSelected ? Colors.white : AppColors.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

