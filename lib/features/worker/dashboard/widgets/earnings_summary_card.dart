import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';

class EarningsSummaryCard extends StatelessWidget {
  final Map<String, String> earnings;
  const EarningsSummaryCard({super.key, required this.earnings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item('Today', earnings['today'] ?? '₹0'),
          Container(width: 1, height: 40, color: AppColors.border),
          _item('This Week', earnings['week'] ?? '₹0'),
          Container(width: 1, height: 40, color: AppColors.border),
          _item('This Month', earnings['month'] ?? '₹0'),
        ],
      ),
    );
  }

  Widget _item(String label, String amount) => Column(
        children: [
          Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.secondaryText)),
          const SizedBox(height: 6),
          Text(amount, style: AppTextStyles.titleMedium.copyWith(color: AppColors.workerBlue)),
        ],
      );
}