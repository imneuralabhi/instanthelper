import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/constants/app_strings.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final double _balance = 1250.0;
  final double _cashback = 150.0;
  final List<Map<String, dynamic>> _transactions = [
    {'type': 'CREDIT', 'desc': 'Added money', 'amount': 500, 'date': 'Today'},
    {'type': 'DEBIT', 'desc': 'Home Cleaning', 'amount': 999, 'date': 'Yesterday'},
    {'type': 'CASHBACK', 'desc': 'Referral reward', 'amount': 50, 'date': '2 days ago'},
    {'type': 'DEBIT', 'desc': 'AC Service', 'amount': 599, 'date': '5 days ago'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.wallet)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(AppDimensions.md),
              padding: const EdgeInsets.all(AppDimensions.lg),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.balance,
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyUtils.format(_balance),
                    style: AppTextStyles.displayMedium.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cashback: ${CurrencyUtils.format(_cashback)}',
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.white.withValues(alpha: 0.7)),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showAddMoneySheet(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.white,
                            side: const BorderSide(color: AppColors.white),
                          ),
                          child: const Text(AppStrings.addMoney),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppStrings.transactionHistory, style: AppTextStyles.titleMedium),
                ],
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppDimensions.md),
              itemCount: _transactions.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, index) {
                final tx = _transactions[index];
                return Row(
                  children: [
                    Icon(
                      tx['type'] == 'CREDIT' || tx['type'] == 'CASHBACK'
                          ? Icons.arrow_downward_rounded
                          : Icons.arrow_upward_rounded,
                      color: tx['type'] == 'CREDIT' || tx['type'] == 'CASHBACK'
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tx['desc'], style: AppTextStyles.bodyMedium),
                          Text(tx['date'], style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    Text(
                      tx['type'] == 'CREDIT' || tx['type'] == 'CASHBACK'
                          ? '+${CurrencyUtils.format(tx['amount'])}'
                          : '-${CurrencyUtils.format(tx['amount'])}',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: tx['type'] == 'CREDIT' || tx['type'] == 'CASHBACK'
                            ? AppColors.success
                            : AppColors.error,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddMoneySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppDimensions.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.addMoney, style: AppTextStyles.titleLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [100, 200, 500, 1000].map((amount) {
                return OutlinedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                  },
                  child: Text(CurrencyUtils.format(amount.toDouble())),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Custom amount',
                prefixText: '₹ ',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(AppStrings.proceed),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
