import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../routes/route_names.dart';
import '../providers/home_provider.dart';
import '../widgets/location_header.dart';
import '../widgets/offer_banner_carousel.dart';
import '../widgets/live_status_card.dart';
import '../widgets/quick_book_row.dart';
import '../widgets/category_filter_chips.dart';
import '../widgets/service_card.dart';
import '../../../../core/widgets/shimmer_loader.dart';
import '../../../../core/widgets/error_widget.dart';

class CustomerHomeScreen extends ConsumerStatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  ConsumerState<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends ConsumerState<CustomerHomeScreen>
    with AutomaticKeepAliveClientMixin {
  final List<String> _searchPlaceholders = [
    'AC Repair',
    'Home Cleaning',
    'Plumbing',
    'Laundry',
    'Painting',
  ];
  int _placeholderIndex = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), _rotatePlaceholder);
  }

  void _rotatePlaceholder() {
    if (mounted) {
      setState(() {
        _placeholderIndex = (_placeholderIndex + 1) % _searchPlaceholders.length;
      });
      Future.delayed(const Duration(seconds: 3), _rotatePlaceholder);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final homeState = ref.watch(homeProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(homeProvider.notifier).loadServices(),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: LocationHeader()),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.md,
                    vertical: AppDimensions.sm,
                  ),
                  child: GestureDetector(
                    onTap: () => context.push(RouteNames.search),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.md,
                        vertical: AppDimensions.md - 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.textHint),
                          const SizedBox(width: AppDimensions.sm),
                          Expanded(
                            child: Text(
                              '${AppStrings.search} ${_searchPlaceholders[_placeholderIndex]}...',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textHint,
                              ),
                            ),
                          ),
                          const Icon(Icons.mic_none, color: AppColors.textHint, size: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (homeState.banners.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.sm),
                    child: OfferBannerCarousel(banners: homeState.banners),
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.md,
                    vertical: AppDimensions.sm,
                  ),
                  child: LiveStatusCard(nearbyWorkers: homeState.nearbyWorkers),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.md),
                  child: QuickBookRow(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppStrings.allServices, style: AppTextStyles.titleLarge),
                      TextButton(
                        onPressed: () => context.push(RouteNames.search),
                        child: Text('See all', style: AppTextStyles.bodySmall),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
                  child: CategoryFilterChips(
                    categories: AppConstants.serviceCategories,
                    selectedCategory: homeState.selectedCategory,
                    onCategorySelected: (cat) {
                      ref.read(homeProvider.notifier).filterByCategory(cat);
                    },
                  ),
                ),
              ),
              if (homeState.isLoading)
                const SliverPadding(
                  padding: EdgeInsets.all(AppDimensions.md),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (_, __) => const ServiceCardShimmer(),
                      childCount: 4,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: AppDimensions.sm,
                      mainAxisSpacing: AppDimensions.sm,
                    ),
                  ),
                )
              else if (homeState.error != null)
                SliverToBoxAdapter(
                  child: AppErrorWidget(
                    message: homeState.error!,
                    onRetry: () => ref.read(homeProvider.notifier).loadServices(),
                  ),
                )
              else if (homeState.filteredServices.isEmpty)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppDimensions.xl),
                    child: Center(child: Text('No services found')),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (_, index) {
                        final service = homeState.filteredServices[index];
                        return ServiceCard(service: service);
                      },
                      childCount: homeState.filteredServices.length,
                    ),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: AppDimensions.sm,
                      mainAxisSpacing: AppDimensions.sm,
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }
}
