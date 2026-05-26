import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class WorkerStatsRow extends StatelessWidget {
  final Map<String, String> stats;
  const WorkerStatsRow({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _stat(stats['rating'] ?? '0.0', 'Rating'),
        _stat(stats['jobs'] ?? '0', 'Total Jobs'),
        _stat(stats['cancelled'] ?? '0', 'Cancelled'),
      ],
    );
  }

  Widget _stat(String value, String label) => Column(children: [Text(value, style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary)), Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary))]);
}
