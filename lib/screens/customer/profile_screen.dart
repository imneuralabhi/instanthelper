import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../context/app_state.dart';
import 'referral_screen.dart';
import 'wallet_screen.dart';
import '../role_selection.dart';

class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppState>().user;
    final initials = user.name.split(' ').map((n) => n[0]).join().substring(0, 2);

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          color: AppColors.customerPrimary,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Row(children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(28)),
                  child: Center(child: Text(initials, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white))),
                ),
                const SizedBox(width: 14),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(user.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                  Text(user.phone, style: const TextStyle(fontSize: 13, color: Colors.white70)),
                ]),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _Section(items: [
          const _Item(icon: Icons.location_on_outlined, label: 'Saved Addresses'),
          _Item(
            icon: Icons.account_balance_wallet_outlined,
            label: 'Pronto Wallet',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletScreen())),
          ),
          _Item(
            icon: Icons.card_giftcard_outlined,
            label: 'Referrals & Rewards',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReferralScreen())),
          ),
        ]),
        const SizedBox(height: 12),
        const _Section(items: [
          _Item(icon: Icons.help_outline, label: 'Help & Support'),
          _Item(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy'),
          _Item(icon: Icons.info_outline, label: 'About Pronto'),
        ]),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GestureDetector(
            onTap: () {
              context.read<AppState>().setLoggedIn(false);
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const RoleSelectionScreen()), (_) => false);
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: const Row(children: [
                Icon(Icons.logout, color: AppColors.error, size: 20),
                SizedBox(width: 12),
                Text('Log Out', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.error)),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final List<_Item> items;
  const _Section({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: items.asMap().entries.map((e) {
          final i = e.key; final item = e.value;
          return Column(children: [
            InkWell(
              onTap: item.onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(children: [
                  Icon(item.icon, size: 20, color: AppColors.textSecondary),
                  const SizedBox(width: 12),
                  Text(item.label, style: const TextStyle(fontSize: 15, color: AppColors.text)),
                  const Spacer(),
                  const Icon(Icons.chevron_right, size: 18, color: AppColors.textTertiary),
                ]),
              ),
            ),
            if (i < items.length - 1) const Divider(height: 1, indent: 48, color: AppColors.border),
          ]);
        }).toList(),
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _Item({required this.icon, required this.label, this.onTap});
}
