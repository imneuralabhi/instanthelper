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
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: s.imageUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(color: AppColors.divider),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(s.name, style: AppTextStyles.headlineLarge),
                      ),
                      if (s.isHot)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.hotBadge,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('HOT',
                              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.starColor, size: 18),
                      const SizedBox(width: 4),
                      Text('${s.rating} (128 reviews)', style: AppTextStyles.bodySmall),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time_rounded, size: 18, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text('${s.durationMinutes} min', style: AppTextStyles.bodySmall),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Description', style: AppTextStyles.titleMedium),
                  const SizedBox(height: 8),
                  Text(s.description, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                  const SizedBox(height: 24),
                  Text("What's Included", style: AppTextStyles.titleMedium),
                  const SizedBox(height: 12),
                  ...['Deep dusting of all surfaces', 'Mopping & vacuuming', 'Bathroom sanitization', 'Kitchen cleaning']
                      .map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 20),
                                const SizedBox(width: 8),
                                Text(item, style: AppTextStyles.bodyMedium),
                              ],
                            ),
                          )),
                  const SizedBox(height: 24),
                  Text('Pricing', style: AppTextStyles.titleMedium),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Service charge', style: AppTextStyles.bodyMedium),
                        if (s.hasDiscount)
                          Text(
                            CurrencyUtils.format(s.basePrice),
                            style: AppTextStyles.bodySmall.copyWith(decoration: TextDecoration.lineThrough),
                          ),
                        Text(
                          CurrencyUtils.format(s.effectivePrice),
                          style: AppTextStyles.price.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, -2))],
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
                        style: AppTextStyles.caption.copyWith(decoration: TextDecoration.lineThrough),
                      ),
                    Text(
                      CurrencyUtils.format(s.effectivePrice),
                      style: AppTextStyles.price.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  text: 'Book Now',
                  onPressed: () {
                    context.push('${RouteNames.slotPicker}?serviceId=${s.id}');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
