import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const transactions = [
      {'title': 'Cashback Reward', 'date': '24 May 2026', 'amount': '+₹60', 'positive': true},
      {'title': 'AC Repair Payment', 'date': '22 May 2026', 'amount': '-₹499', 'positive': false},
      {'title': 'Referral Bonus', 'date': '19 May 2026', 'amount': '+₹100', 'positive': true},
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Pronto Wallet'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4))]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Current Balance', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 6),
                const Text('₹ 1,240', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text)),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(color: AppColors.customerPrimary, borderRadius: BorderRadius.circular(12)),
                      child: const Text('Add Money', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(12)),
                      child: const Text('Cashback', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDark)),
                    ),
                  ),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Transactions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 12),
          ...transactions.map((t) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(10)),
                  child: Icon(t['positive'] as bool ? Icons.savings_outlined : Icons.payment_outlined,
                    color: AppColors.customerPrimary, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t['title'] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                    const SizedBox(height: 4),
                    Text(t['date'] as String, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ]),
                ),
                Text(t['amount'] as String,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: (t['positive'] as bool) ? AppColors.customerPrimaryDark : AppColors.text)),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
