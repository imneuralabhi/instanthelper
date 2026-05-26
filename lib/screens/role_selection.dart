import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../context/app_state.dart';
import 'customer/customer_home.dart';
import 'professional/worker_dashboard.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(32)),
                child: const Center(child: Text('✦', style: TextStyle(fontSize: 28, color: AppColors.customerPrimary))),
              ),
              const SizedBox(height: 12),
              const Text('Pronto', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 4),
              const Text('Home services, at your doorstep', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 32),
              const Text('🏠', style: TextStyle(fontSize: 72)),
              const SizedBox(height: 24),
              const Text('Choose how you\'d like to continue',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
              const SizedBox(height: 20),

              // Customer card
              _RoleCard(
                emoji: '🛒',
                title: 'Continue as Customer',
                subtitle: 'Book home services near you',
                bgColor: AppColors.white,
                titleColor: AppColors.text,
                subtitleColor: AppColors.textSecondary,
                iconBg: AppColors.customerPrimaryLight,
                arrowBg: AppColors.customerPrimaryLight,
                arrowColor: AppColors.customerPrimary,
                border: true,
                onTap: () {
                  context.read<AppState>().setMode(AppMode.customer);
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CustomerHomeScreen()));
                },
              ),
              const SizedBox(height: 12),

              // Worker card
              _RoleCard(
                emoji: '🔧',
                title: 'Continue as Worker',
                subtitle: 'Manage jobs and earnings',
                bgColor: AppColors.workerPrimary,
                titleColor: AppColors.white,
                subtitleColor: Colors.white70,
                iconBg: Colors.white24,
                arrowBg: Colors.white24,
                arrowColor: AppColors.white,
                border: false,
                onTap: () {
                  context.read<AppState>().setMode(AppMode.worker);
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WorkerDashboardScreen()));
                },
              ),
              const SizedBox(height: 24),

              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  children: [
                    TextSpan(text: 'By continuing, you agree to our '),
                    TextSpan(text: 'Terms', style: TextStyle(color: AppColors.customerPrimary, fontWeight: FontWeight.w600)),
                    TextSpan(text: ' & '),
                    TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.customerPrimary, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color bgColor;
  final Color titleColor;
  final Color subtitleColor;
  final Color iconBg;
  final Color arrowBg;
  final Color arrowColor;
  final bool border;
  final VoidCallback onTap;

  const _RoleCard({
    required this.emoji, required this.title, required this.subtitle,
    required this.bgColor, required this.titleColor, required this.subtitleColor,
    required this.iconBg, required this.arrowBg, required this.arrowColor,
    required this.border, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: border ? Border.all(color: AppColors.customerPrimaryLight, width: 1.5) : null,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(14)),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 26))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: titleColor)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 13, color: subtitleColor)),
                ],
              ),
            ),
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: arrowBg, borderRadius: BorderRadius.circular(16)),
              child: Center(child: Text('›', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: arrowColor))),
            ),
          ],
        ),
      ),
    );
  }
}
