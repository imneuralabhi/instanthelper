import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../routes/route_names.dart';

class BookingSummaryScreen extends StatelessWidget {
  final Map<String, dynamic>? bookingData;
  const BookingSummaryScreen({super.key, this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColors.mainBackground,
        title: Text(AppStrings.bookingSummary, style: AppTextStyles.titleLarge),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back_rounded, size: 20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppDimensions.md),
            _SummaryCard(
              title: 'Service',
              icon: Icons.cleaning_services_rounded,
              child: Text('Full Home Cleaning', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: AppDimensions.md),
            _SummaryCard(
              title: 'Date & Time',
              icon: Icons.calendar_today_rounded,
              child: Text('Tomorrow, 15 Jan 2024 at 10:00 AM', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: AppDimensions.md),
            _SummaryCard(
              title: 'Address',
              icon: Icons.location_on_rounded,
              child: Text('123, Green Park, New Delhi - 110016', style: AppTextStyles.bodyLarge),
            ),
            const SizedBox(height: AppDimensions.lg),
            Text('Price Breakdown', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.md),
            Container(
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
              child: Column(
                children: [
                  _priceRow('Base price', '₹1,499'),
                  _priceRow('Discount', '-₹500', isDiscount: true),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  _priceRow('Total', '₹999', isTotal: true),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.xxl),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: AppButton(
            text: 'Proceed to Payment',
            onPressed: () => context.push(RouteNames.payment),
            useGradient: true,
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
                ? AppTextStyles.price.copyWith(color: AppColors.primaryOrange)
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
  final IconData icon;

  const _SummaryCard({required this.title, required this.child, required this.icon});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.softOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.primaryOrange),
              ),
              const SizedBox(width: 12),
              Text(title, style: AppTextStyles.labelSmall.copyWith(color: AppColors.secondaryText)),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}