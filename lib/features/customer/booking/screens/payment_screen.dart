import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../routes/route_names.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic>? bookingData;
  const PaymentScreen({super.key, this.bookingData});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'UPI';
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColors.mainBackground,
        title: Text(AppStrings.payment, style: AppTextStyles.titleLarge),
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
            Text('Select Payment Method', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.lg),
            ...AppConstants.paymentMethods.map((method) => _PaymentMethodTile(
                  method: method,
                  isSelected: _selectedMethod == method,
                  onTap: () => setState(() => _selectedMethod = method),
                )),
            const SizedBox(height: AppDimensions.lg),
            Container(
              padding: const EdgeInsets.all(AppDimensions.lg),
              decoration: BoxDecoration(
                gradient: AppColors.softOrangeGradient,
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.softOrange.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Amount to pay', style: AppTextStyles.bodyMedium),
                  Text(CurrencyUtils.format(999), style: AppTextStyles.price),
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
            text: 'Pay ${CurrencyUtils.format(999)}',
            onPressed: _isProcessing ? null : _processPayment,
            isLoading: _isProcessing,
            useGradient: true,
          ),
        ),
      ),
    );
  }

  void _processPayment() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.go('${RouteNames.bookingConfirmed}?bookingNumber=PRN-20240115');
    }
  }
}

class _PaymentMethodTile extends StatelessWidget {
  final String method;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentMethodTile({required this.method, required this.isSelected, required this.onTap});

  IconData get _icon {
    switch (method) {
      case 'UPI':
        return Icons.qr_code_2_rounded;
      case 'CARD':
        return Icons.credit_card_rounded;
      case 'WALLET':
        return Icons.account_balance_wallet_rounded;
      case 'COD':
        return Icons.money_rounded;
      default:
        return Icons.payment_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.softOrange : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(
            color: isSelected ? AppColors.primaryOrange : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryOrange.withOpacity(0.1) : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_icon, color: isSelected ? AppColors.primaryOrange : AppColors.secondaryText),
            ),
            const SizedBox(width: 14),
            Text(method, style: AppTextStyles.labelMedium),
            const Spacer(),
            if (isSelected)
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.check_rounded, color: AppColors.white, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}