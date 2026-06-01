import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../routes/route_names.dart';

class BookingSummaryScreen extends StatelessWidget {
  final Map<String, dynamic>? bookingData;
  const BookingSummaryScreen({super.key, this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.bookingSummary)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SummaryCard(
              title: 'Service',
              child: Text('Full Home Cleaning', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: 12),
            _SummaryCard(
              title: 'Date & Time',
              child: Text('Tomorrow, 15 Jan 2024 at 10:00 AM', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: 12),
            _SummaryCard(
              title: 'Address',
              child: Text('123, Green Park, New Delhi - 110016', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: 24),
            Text('Price Breakdown', style: AppTextStyles.titleMedium),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              child: Column(
                children: [
                  _priceRow('Base price', '₹1,499'),
                  _priceRow('Discount', '-₹500', isDiscount: true),
                  const Divider(),
                  _priceRow('Total', '₹999', isTotal: true),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, -2))],
        ),
        child: SafeArea(
          child: AppButton(
            text: 'Proceed to Payment',
            onPressed: () => context.push(RouteNames.payment),
          ),
        ),
      ),
    );
  }

  Widget _priceRow(String label, String amount, {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal ? AppTextStyles.labelLarge : AppTextStyles.bodyMedium,
          ),
          Text(
            amount,
            style: isTotal
                ? AppTextStyles.price.copyWith(color: AppColors.primary)
                : isDiscount
                    ? AppTextStyles.bodyMedium.copyWith(color: AppColors.success)
                    : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SummaryCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }
}
