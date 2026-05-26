import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/shimmer_loader.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../models/service_model.dart';
import '../../../../routes/route_names.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const ServiceCard({super.key, required this.service});

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'cleaning':
        return Icons.cleaning_services_rounded;
      case 'laundry':
        return Icons.local_laundry_service_rounded;
      case 'ac repair':
        return Icons.ac_unit_rounded;
      case 'repairs':
        return Icons.build_rounded;
      case 'painting':
        return Icons.format_paint_rounded;
      case 'plumbing':
        return Icons.plumbing_rounded;
      case 'electrician':
        return Icons.electrical_services_rounded;
      case 'pest control':
        return Icons.bug_report_rounded;
      case 'beauty':
        return Icons.face_retouching_natural_rounded;
      default:
        return Icons.home_repair_service_rounded;
    }
  }

  Color _categoryBgColor(String category) {
    switch (category.toLowerCase()) {
      case 'cleaning':
        return const Color(0xFFF0FDF4);
      case 'laundry':
        return const Color(0xFFFAF5FF);
      case 'ac repair':
        return const Color(0xFFF0F9FF);
      case 'repairs':
        return const Color(0xFFFEFCE8);
      case 'painting':
        return const Color(0xFFFFF7ED);
      case 'plumbing':
        return const Color(0xFFECFEFF);
      case 'electrician':
        return const Color(0xFFFEF9C3);
      case 'pest control':
        return const Color(0xFFFEF2F2);
      case 'beauty':
        return const Color(0xFFFDF4FF);
      default:
        return AppColors.lightOrangeSurface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('${RouteNames.serviceDetail}?id=${service.id}');
      },
      child: Container(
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
            Stack(
              children: [
                if (service.imageUrl != null)
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppDimensions.radiusLg),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: service.imageUrl!,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => const ShimmerLoader(height: 110),
                      errorWidget: (_, __, ___) => Container(
                        height: 110,
                        color: _categoryBgColor(service.category),
                        child: Icon(
                          _categoryIcon(service.category),
                          size: 40,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    height: 110,
                    decoration: BoxDecoration(
                      color: _categoryBgColor(service.category),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppDimensions.radiusLg),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        _categoryIcon(service.category),
                        size: 40,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                  ),
                if (service.isHot)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryOrange.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        AppStrings.hotDeal,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                if (service.rating > 0)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryDark.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: AppColors.starColor, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            service.rating.toStringAsFixed(1),
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: AppTextStyles.labelMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        if (service.hasDiscount) ...[
                          Text(
                            CurrencyUtils.format(service.basePrice),
                            style: AppTextStyles.caption.copyWith(
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.secondaryText,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          CurrencyUtils.format(service.effectivePrice),
                          style: AppTextStyles.priceSmall,
                        ),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: AppStrings.quickBook,
                        onPressed: () {
                          context.push('${RouteNames.slotPicker}?serviceId=${service.id}');
                        },
                        height: 36,
                        isOutlined: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}