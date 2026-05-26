import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../data/services.dart';

class ServiceCard extends StatelessWidget {
  final Service service;
  final VoidCallback onTap;
  final double width;

  const ServiceCard({super.key, required this.service, required this.onTap, required this.width});

  Color get _cardBg {
    switch (kServiceCardColors[service.id]) {
      case 'cleaning': return AppColors.cardCleaning;
      case 'maid': return AppColors.cardMaid;
      case 'laundry': return AppColors.cardLaundry;
      case 'plumbing': return AppColors.cardPlumbing;
      case 'electrician': return AppColors.cardElectrician;
      case 'kitchen': return AppColors.cardKitchen;
      default: return AppColors.cardDefault;
    }
  }

  @override
  Widget build(BuildContext context) {
    final badge = kBadges[service.id];
    final origPrice = (service.startingPrice * 1.5).round();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(color: _cardBg, borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.all(10),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                Center(child: Text(service.emoji, style: const TextStyle(fontSize: 36))),
                const SizedBox(height: 6),
                Text(service.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text)),
                const SizedBox(height: 4),
                Row(children: [
                  Text('₹${service.startingPrice}',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.text)),
                  const SizedBox(width: 4),
                  Text('₹$origPrice',
                    style: const TextStyle(fontSize: 10, color: AppColors.textTertiary, decoration: TextDecoration.lineThrough)),
                ]),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('Quick Book',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDark)),
                ),
              ],
            ),
            // Rating pill top right
            Positioned(
              top: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(8)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Text('⭐', style: TextStyle(fontSize: 9)),
                  const SizedBox(width: 2),
                  Text('${service.rating}', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.text)),
                ]),
              ),
            ),
            // Badge top left
            if (badge != null)
              Positioned(
                top: 0, left: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: badge['color'] == 'red' ? const Color(0xFFef4444) : const Color(0xFF0891b2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(badge['label']!,
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
