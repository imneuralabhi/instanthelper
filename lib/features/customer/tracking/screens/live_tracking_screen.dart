import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../routes/route_names.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String bookingId;
  const LiveTrackingScreen({super.key, required this.bookingId});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final String _currentStatus = 'ON_THE_WAY';
  final List<String> _statusSteps = ['REQUESTED', 'ACCEPTED', 'ON_THE_WAY', 'ARRIVED', 'IN_PROGRESS', 'COMPLETED'];

  @override
  Widget build(BuildContext context) {
    final currentIndex = _statusSteps.indexOf(_currentStatus);
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.liveTracking)),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(target: LatLng(28.6139, 77.2090), zoom: 14),
            markers: {
              const Marker(
                markerId: MarkerId('worker'),
                position: LatLng(28.6150, 77.2100),
                infoWindow: InfoWindow(title: 'Worker'),
              ),
            },
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.35,
            maxChildSize: 0.7,
            builder: (_, controller) => Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.all(AppDimensions.md),
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.divider,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _WorkerCard(),
                  const SizedBox(height: 20),
                  Text('Status', style: AppTextStyles.titleMedium),
                  const SizedBox(height: 12),
                  ..._statusSteps.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final status = entry.value;
                    final isCompleted = idx <= currentIndex;
                    final isCurrent = idx == currentIndex;
                    return _StatusStep(
                      label: status.replaceAll('_', ' ').toLowerCase().replaceAllMapped(
                            RegExp(r'\b\w'),
                            (m) => m.group(0)!.toUpperCase(),
                          ),
                      isCompleted: isCompleted,
                      isCurrent: isCurrent,
                      isFirst: idx == 0,
                      isLast: idx == _statusSteps.length - 1,
                    );
                  }),
                  const SizedBox(height: 16),
                  if (['REQUESTED', 'ACCEPTED'].contains(_currentStatus))
                    AppButton(
                      text: AppStrings.cancelBooking,
                      onPressed: () {
                        SnackbarUtils.showInfo(context, 'Cancellation requested');
                        context.pop();
                      },
                      backgroundColor: AppColors.error,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: AppColors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Rajesh Kumar', style: AppTextStyles.labelLarge),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppColors.starColor, size: 14),
                    const SizedBox(width: 4),
                    Text('4.8 · 342 jobs', style: AppTextStyles.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.primary),
                onPressed: () => context.push('${RouteNames.chat}?bookingId=booking-001'),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.phone_rounded, color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusStep extends StatelessWidget {
  final String label;
  final bool isCompleted;
  final bool isCurrent;
  final bool isFirst;
  final bool isLast;

  const _StatusStep({
    required this.label,
    required this.isCompleted,
    required this.isCurrent,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (!isFirst)
              Container(
                width: 2,
                height: 12,
                color: isCompleted ? AppColors.primary : AppColors.divider,
              ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCompleted ? AppColors.primary : AppColors.divider,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check_rounded, color: AppColors.white, size: 14)
                  : isCurrent
                      ? Container(
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        )
                      : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 24,
                color: isCompleted ? AppColors.primary : AppColors.divider,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isCompleted || isCurrent ? AppColors.textPrimary : AppColors.textHint,
              fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
