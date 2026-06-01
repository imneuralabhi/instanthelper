import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';

class AssignedJobCard extends StatelessWidget {
  final Map<String, String> job;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  const AssignedJobCard({super.key, required this.job, required this.onAccept, required this.onReject});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(AppDimensions.radiusMd), border: Border.all(color: AppColors.cardBorder)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Expanded(child: Text(job['service'] ?? '', style: AppTextStyles.labelLarge)), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.warning.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)), child: Text('Pending', style: AppTextStyles.bodySmall.copyWith(color: AppColors.warning, fontWeight: FontWeight.w600)))]),
          const SizedBox(height: 8),
          Text('${job['date'] ?? ''} · ${job['address'] ?? ''}', style: AppTextStyles.bodySmall),
          const SizedBox(height: 12),
          Row(children: [Expanded(child: AppButton(text: 'Reject', onPressed: onReject, isOutlined: true)), const SizedBox(width: 12), Expanded(child: AppButton(text: 'Accept', onPressed: onAccept))]),
        ],
      ),
    );
  }
}
