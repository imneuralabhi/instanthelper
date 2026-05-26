import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';

class AvailabilityToggle extends StatelessWidget {
  final bool isAvailable;
  final ValueChanged<bool> onChanged;
  const AvailabilityToggle({super.key, required this.isAvailable, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isAvailable),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(color: isAvailable ? AppColors.success : AppColors.textHint, borderRadius: BorderRadius.circular(24)),
        child: Text(isAvailable ? 'Available' : 'Unavailable', style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
