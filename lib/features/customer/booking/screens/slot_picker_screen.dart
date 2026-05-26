import 'package:flutter/material.dart' hide DateUtils;
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../routes/route_names.dart';

class SlotPickerScreen extends StatefulWidget {
  final String serviceId;
  const SlotPickerScreen({super.key, required this.serviceId});

  @override
  State<SlotPickerScreen> createState() => _SlotPickerScreenState();
}

class _SlotPickerScreenState extends State<SlotPickerScreen> {
  DateTime? _selectedDate;
  DateTime? _selectedTime;
  final List<DateTime> _dates = DateUtils.getNext7Days();
  final List<DateTime> _times = DateUtils.generateTimeSlots(date: DateTime.now());

  @override
  void initState() {
    super.initState();
    _selectedDate = _dates.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColors.mainBackground,
        title: Text(AppStrings.selectDate, style: AppTextStyles.titleLarge),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back_rounded, size: 20),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 110,
            padding: const EdgeInsets.symmetric(vertical: AppDimensions.md),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.horizontalPadding),
              itemCount: _dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, index) {
                final date = _dates[index];
                final isSelected = date == _selectedDate;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 68,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primaryOrange : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                      border: Border.all(
                        color: isSelected ? AppColors.primaryOrange : AppColors.border,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primaryOrange.withOpacity(0.25),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateUtils.formatShortDay(date),
                          style: AppTextStyles.caption.copyWith(
                            color: isSelected ? AppColors.white.withOpacity(0.8) : AppColors.secondaryText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${date.day}',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: isSelected ? AppColors.white : AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(height: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.md),
                  Text(AppStrings.selectTime, style: AppTextStyles.titleMedium),
                  const SizedBox(height: AppDimensions.lg),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _times.map((time) {
                      final isSelected = time == _selectedTime;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTime = time),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryOrange : AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                            border: Border.all(
                              color: isSelected ? AppColors.primaryOrange : AppColors.border,
                            ),
                          ),
                          child: Text(
                            DateUtils.formatTime(time),
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: isSelected ? AppColors.white : AppColors.primaryText,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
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
          child: AppButton(
            text: AppStrings.continue_,
            onPressed: _selectedDate != null && _selectedTime != null
                ? () => context.push(RouteNames.addressSelection)
                : null,
            useGradient: true,
          ),
        ),
      ),
    );
  }
}