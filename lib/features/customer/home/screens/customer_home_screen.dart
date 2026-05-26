import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../routes/route_names.dart';
import '../providers/home_provider.dart';
import '../widgets/location_header.dart';
import '../widgets/offer_banner_carousel.dart';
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

  static const _offerCards = [
    _OfferCard(
      title: '15% OFF',
      subtitle: 'On your first booking',
      code: 'PRONTO15',
      color1: Color(0xFFF97316),
      color2: Color(0xFFEA580C),
      icon: Icons.cleaning_services_rounded,
    ),
    _OfferCard(
      title: 'FREE AC Check',
      subtitle: 'Book AC service today',
      code: 'FREEAC',
      color1: Color(0xFF2563EB),
      color2: Color(0xFF1D4EDA),
      icon: Icons.ac_unit_rounded,
    ),
    _OfferCard(
      title: '₹100 Cashback',
      subtitle: 'On wallet recharge ₹500+',
      code: 'WALLET100',
      color1: Color(0xFF7C3AED),
      color2: Color(0xFF6D28D9),
      icon: Icons.account_balance_wallet_rounded,
    ),
    _OfferCard(
      title: 'Refer & Earn',
      subtitle: 'Get ₹50 per referral',
      code: 'REFER50',
      color1: Color(0xFF059669),
      color2: Color(0xFF047857),
      icon: Icons.card_giftcard_rounded,
    ),
  ];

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
      backgroundColor: AppColors.mainBackground,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(homeProvider.notifier).loadServices(),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: const LocationHeader()),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.horizontalPadding,
                    vertical: AppDimensions.md,
                  ),
                  child: GestureDetector(
                    onTap: () => context.push(RouteNames.search),
                    child: Container(
                      height: AppDimensions.searchBarHeight,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.md,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowLight,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.secondaryText, size: 22),
                          const SizedBox(width: AppDimensions.sm),
                          Expanded(
                            child: Text(
                              '${AppStrings.search} ${_searchPlaceholders[_placeholderIndex]}...',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.softOrange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.mic_none, color: AppColors.primaryOrange, size: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (homeState.banners.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.md),
                    child: OfferBannerCarousel(banners: homeState.banners),
                  ),
                ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: AppDimensions.offerCardHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.horizontalPadding),
                    itemCount: _offerCards.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (_, index) {
                      final card = _offerCards[index];
                      return Container(
                        width: AppDimensions.offerCardWidth,
                        height: AppDimensions.offerCardHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [card.color1, card.color2],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                          boxShadow: [
                            BoxShadow(
                              color: card.color1.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  card.subtitle,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.white38,
                                    ),
                                  ),
                                  child: Text(
                                    card.code,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Positioned(
                              right: -10,
                              bottom: -6,
                              child: Icon(
                                card.icon,
                                size: 50,
                                color: Colors.white.withOpacity(0.25),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.horizontalPadding,
                    AppDimensions.sectionSpacing,
                    AppDimensions.horizontalPadding,
                    0,
                  ),
                  child: const QuickBookRow(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppStrings.allServices, style: AppTextStyles.titleLarge),
                      TextButton(
                        onPressed: () => context.push(RouteNames.search),
                        child: Text('See all', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryOrange)),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.horizontalPadding),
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
                SliverPadding(
                  padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (_, __) => const ServiceCardShimmer(),
                      childCount: 4,
                    ),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: AppDimensions.md,
                      mainAxisSpacing: AppDimensions.md,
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
                  padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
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
                      childAspectRatio: 0.72,
                      crossAxisSpacing: AppDimensions.md,
                      mainAxisSpacing: AppDimensions.md,
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.xxl)),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferCard {
  final String title;
  final String subtitle;
  final String code;
  final Color color1;
  final Color color2;
  final IconData icon;

  const _OfferCard({
    required this.title,
    required this.subtitle,
    required this.code,
    required this.color1,
    required this.color2,
    required this.icon,
  });
}