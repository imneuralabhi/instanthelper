import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../data/services.dart';
import '../widgets/scale_on_press.dart';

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

    return ScaleOnPress(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: _cardBg, 
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                Center(
                  child: Hero(
                    tag: 'service_emoji_${service.id}',
                    child: Text(service.emoji, style: const TextStyle(fontSize: 38)),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  service.name, 
                  maxLines: 1, 
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text, fontFamily: 'Poppins'),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '₹${service.startingPrice}',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.text, fontFamily: 'Poppins'),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '₹$origPrice',
                      style: const TextStyle(
                        fontSize: 10, 
                        color: AppColors.textTertiary, 
                        decoration: TextDecoration.lineThrough,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.customerPrimary.withOpacity(0.1), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.customerPrimary.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Text(
                    'Quick Book',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.customerPrimary, fontFamily: 'Poppins'),
                  ),
                ),
              ],
            ),
            // Rating pill top right
            Positioned(
              top: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9), 
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min, 
                  children: [
                    const Text('⭐', style: TextStyle(fontSize: 9)),
                    const SizedBox(width: 2),
                    Text(
                      '${service.rating}', 
                      style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.text, fontFamily: 'Poppins'),
                    ),
                  ],
                ),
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
                  child: Text(
                    badge['label']!,
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5, fontFamily: 'Poppins'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
