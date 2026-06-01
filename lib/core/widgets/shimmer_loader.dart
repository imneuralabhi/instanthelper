import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

class ShimmerLoader extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerLoader({
    super.key,
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.background,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.radiusSm),
        ),
      ),
    );
  }
}

class ServiceCardShimmer extends StatelessWidget {
  const ServiceCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusMd)),
            child: ShimmerLoader(width: double.infinity, height: 120),
          ),
          Padding(
            padding: EdgeInsets.all(AppDimensions.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLoader(width: double.infinity, height: 14),
                SizedBox(height: AppDimensions.xs),
                ShimmerLoader(width: 60, height: 12),
                SizedBox(height: AppDimensions.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShimmerLoader(width: 50, height: 16),
                    ShimmerLoader(width: 60, height: 24),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ListShimmer extends StatelessWidget {
  final int itemCount;

  const ListShimmer({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.md),
      itemCount: itemCount,
      separatorBuilder: (_, __) => const SizedBox(height: AppDimensions.md),
      itemBuilder: (_, __) => const Row(
        children: [
          CircleAvatar(radius: 24, backgroundColor: AppColors.divider),
          SizedBox(width: AppDimensions.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLoader(width: double.infinity, height: 14),
                SizedBox(height: AppDimensions.xs),
                ShimmerLoader(width: 100, height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenShimmer extends StatelessWidget {
  const ScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.md),
      child: Column(
        children: [
          ShimmerLoader(width: double.infinity, height: 120),
          SizedBox(height: AppDimensions.md),
          Row(
            children: [
              Expanded(child: ServiceCardShimmer()),
              SizedBox(width: AppDimensions.sm),
              Expanded(child: ServiceCardShimmer()),
            ],
          ),
          SizedBox(height: AppDimensions.md),
          Row(
            children: [
              Expanded(child: ServiceCardShimmer()),
              SizedBox(width: AppDimensions.sm),
              Expanded(child: ServiceCardShimmer()),
            ],
          ),
        ],
      ),
    );
  }
}
