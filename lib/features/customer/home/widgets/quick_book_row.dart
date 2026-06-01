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

  const _QuickBookItem({required this.label, required this.icon, required this.category});
}

class QuickBookRow extends StatelessWidget {
  static const List<_QuickBookItem> _items = [
    _QuickBookItem(label: 'Cleaning', icon: Icons.cleaning_services_rounded, category: 'Cleaning'),
    _QuickBookItem(label: 'Laundry', icon: Icons.local_laundry_service_rounded, category: 'Laundry'),
    _QuickBookItem(label: 'Repairs', icon: Icons.build_rounded, category: 'Repairs'),
    _QuickBookItem(label: 'AC', icon: Icons.ac_unit_rounded, category: 'AC Repair'),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(item.icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
