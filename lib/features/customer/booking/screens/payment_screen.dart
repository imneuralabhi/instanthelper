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
      appBar: AppBar(title: const Text(AppStrings.payment)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Payment Method', style: AppTextStyles.titleMedium),
            const SizedBox(height: 16),
            ...AppConstants.paymentMethods.map((method) => _PaymentMethodTile(
                  method: method,
                  isSelected: _selectedMethod == method,
                  onTap: () => setState(() => _selectedMethod = method),
                )),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Amount to pay', style: AppTextStyles.bodyMedium),
                  Text(CurrencyUtils.format(999), style: AppTextStyles.price.copyWith(color: AppColors.primary)),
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
            text: 'Pay ${CurrencyUtils.format(999)}',
            onPressed: _isProcessing ? null : _processPayment,
            isLoading: _isProcessing,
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
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.cardBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(_icon, color: isSelected ? AppColors.primary : AppColors.textSecondary),
            const SizedBox(width: 12),
            Text(method, style: AppTextStyles.labelMedium),
            const Spacer(),
            if (isSelected) const Icon(Icons.check_circle_rounded, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
