import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../routes/route_names.dart';

class CustomerProfileScreen extends ConsumerWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profile)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.lg),
            const CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.primaryLight,
              child: Icon(Icons.person_outline_rounded, size: 48, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            Text('John Doe', style: AppTextStyles.headlineMedium),
            Text('+91 9876543210', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.push(RouteNames.editProfile),
              child: Text(AppStrings.editProfile, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
            ),
            const SizedBox(height: 24),
            _ProfileMenuItem(
              icon: Icons.location_on_outlined,
              title: AppStrings.savedAddresses,
              onTap: () => context.push(RouteNames.savedAddresses),
            ),
            _ProfileMenuItem(
              icon: Icons.receipt_long_outlined,
              title: AppStrings.bookingHistory,
              onTap: () => context.push(RouteNames.bookingHistory),
            ),
            _ProfileMenuItem(
              icon: Icons.account_balance_wallet_outlined,
              title: AppStrings.wallet,
              onTap: () => context.push(RouteNames.wallet),
            ),
            _ProfileMenuItem(
              icon: Icons.card_giftcard_outlined,
              title: AppStrings.referAndEarn,
              onTap: () => context.push(RouteNames.referral),
            ),
            _ProfileMenuItem(
              icon: Icons.notifications_outlined,
              title: AppStrings.notifications,
              onTap: () => context.push(RouteNames.notifications),
            ),
            _ProfileMenuItem(
              icon: Icons.help_outline_rounded,
              title: AppStrings.helpCenter,
              onTap: () => context.push(RouteNames.helpCenter),
            ),
            const Divider(),
            _ProfileMenuItem(
              icon: Icons.logout_rounded,
              title: AppStrings.logout,
              textColor: AppColors.error,
              onTap: () {
                SnackbarUtils.showInfo(context, 'Logged out');
                context.go(RouteNames.roleSelection);
              },
            ),
            const SizedBox(height: AppDimensions.xl),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? AppColors.textSecondary),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(color: textColor ?? AppColors.textPrimary),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
      onTap: onTap,
    );
  }
}
