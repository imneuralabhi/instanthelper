import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../routes/route_names.dart';

class _QuickBookItem {
  final String label;
  final IconData icon;
  final String category;
  final Color bgColor;

  const _QuickBookItem({
    required this.label,
    required this.icon,
    required this.category,
    required this.bgColor,
  });
}

class QuickBookRow extends StatelessWidget {
  static const List<_QuickBookItem> _items = [
    _QuickBookItem(label: 'Cleaning', icon: Icons.cleaning_services_rounded, category: 'Cleaning', bgColor: Color(0xFFF0FDF4)),
    _QuickBookItem(label: 'Laundry', icon: Icons.local_laundry_service_rounded, category: 'Laundry', bgColor: Color(0xFFFAF5FF)),
    _QuickBookItem(label: 'Repairs', icon: Icons.build_rounded, category: 'Repairs', bgColor: Color(0xFFFEFCE8)),
    _QuickBookItem(label: 'AC', icon: Icons.ac_unit_rounded, category: 'AC Repair', bgColor: Color(0xFFF0F9FF)),
  ];

  const QuickBookRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Book', style: AppTextStyles.titleLarge),
        const SizedBox(height: AppDimensions.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _items.map((item) => _QuickBookButton(item: item)).toList(),
        ),
      ],
    );
  }
}

class _QuickBookButton extends StatelessWidget {
  final _QuickBookItem item;

  const _QuickBookButton({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(RouteNames.search);
      },
      child: Column(
        children: [
          Container(
            width: AppDimensions.quickActionSize,
            height: AppDimensions.quickActionSize,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowLight,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(item.icon, color: AppColors.primaryOrange, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            item.label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}