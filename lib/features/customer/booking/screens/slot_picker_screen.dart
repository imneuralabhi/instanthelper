import 'package:flutter/material.dart';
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
      appBar: AppBar(title: const Text(AppStrings.selectDate)),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(AppDimensions.md),
              itemCount: _dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final date = _dates[index];
                final isSelected = date == _selectedDate;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 64,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.cardBorder),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateUtils.formatShortDay(date),
                          style: (isSelected ? AppTextStyles.caption.copyWith(color: AppColors.white) : AppTextStyles.caption),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${date.day}',
                          style: (isSelected
                              ? AppTextStyles.titleMedium.copyWith(color: AppColors.white)
                              : AppTextStyles.titleMedium),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.selectTime, style: AppTextStyles.titleMedium),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _times.map((time) {
                      final isSelected = time == _selectedTime;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTime = time),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: isSelected ? AppColors.primary : AppColors.cardBorder),
                          ),
                          child: Text(
                            DateUtils.formatTime(time),
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: isSelected ? AppColors.white : AppColors.textPrimary,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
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
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, -2))],
        ),
        child: SafeArea(
          child: AppButton(
            text: AppStrings.continue_,
            onPressed: _selectedDate != null && _selectedTime != null
                ? () => context.push(RouteNames.addressSelection)
                : null,
          ),
        ),
      ),
    );
  }
}
