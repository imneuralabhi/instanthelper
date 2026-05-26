import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/shimmer_loader.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../routes/route_names.dart';
import '../../../../models/service_model.dart';

class ServiceDetailScreen extends ConsumerStatefulWidget {
  final String serviceId;
  const ServiceDetailScreen({super.key, required this.serviceId});

  @override
  ConsumerState<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends ConsumerState<ServiceDetailScreen> {
  ServiceModel? _service;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadService();
  }

  Future<void> _loadService() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      setState(() {
        _service = ServiceModel(
          id: widget.serviceId,
          name: 'Full Home Cleaning',
          category: 'Cleaning',
          description:
              'Complete home cleaning service including dusting, mopping, vacuuming, and bathroom sanitization. Our trained professionals use eco-friendly products.',
          imageUrl: 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800',
          basePrice: 1499,
          discountedPrice: 999,
          durationMinutes: 120,
          rating: 4.8,
          isHot: true,
          createdAt: DateTime.now(),
        );
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: ShimmerLoader());
    if (_service == null) return const Scaffold(body: Center(child: Text('Error')));

    final s = _service!;
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.primaryDark,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.arrow_back, color: AppColors.white),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: s.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: s.imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: AppColors.border),
                    )
                  : Container(color: AppColors.border),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.mainBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radiusXl),
                  topRight: Radius.circular(AppDimensions.radiusXl),
                ),
              ),
              padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.lg),
                  Row(
                    children: [
                      Expanded(
                        child: Text(s.name, style: AppTextStyles.headlineLarge),
                      ),
                      if (s.isHot)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryOrange.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Text(
                            'HOT',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.starColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, color: AppColors.starColor, size: 16),
                            const SizedBox(width: 4),
                            Text('${s.rating}', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryText)),
                            const SizedBox(width: 4),
                            Text('(128 reviews)', style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.access_time_rounded, size: 18, color: AppColors.secondaryText),
                      const SizedBox(width: 6),
                      Text('${s.durationMinutes} min', style: AppTextStyles.bodySmall),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.lg),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Description', style: AppTextStyles.titleMedium),
                        const SizedBox(height: 12),
                        Text(
                          s.description,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.secondaryText,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text("What's Included", style: AppTextStyles.titleMedium),
                  const SizedBox(height: 14),
                  ...['Deep dusting of all surfaces', 'Mopping & vacuuming', 'Bathroom sanitization', 'Kitchen cleaning'].map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 18),
                          ),
                          const SizedBox(width: 12),
                          Text(item, style: AppTextStyles.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.lg),
                    decoration: BoxDecoration(
                      gradient: AppColors.softOrangeGradient,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Service charge', style: AppTextStyles.bodyMedium),
                            if (s.hasDiscount) ...[
                              const SizedBox(height: 4),
                              Text(
                                CurrencyUtils.format(s.basePrice),
                                style: AppTextStyles.bodySmall.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ],
                          ],
                        ),
                        Text(
                          CurrencyUtils.format(s.effectivePrice),
                          style: AppTextStyles.price,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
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
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (s.hasDiscount)
                      Text(
                        CurrencyUtils.format(s.basePrice),
                        style: AppTextStyles.bodySmall.copyWith(
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    Text(
                      CurrencyUtils.format(s.effectivePrice),
                      style: AppTextStyles.price,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: AppButton(
                  text: 'Book Now',
                  onPressed: () {
                    context.push('${RouteNames.slotPicker}?serviceId=${s.id}');
                  },
                  useGradient: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}