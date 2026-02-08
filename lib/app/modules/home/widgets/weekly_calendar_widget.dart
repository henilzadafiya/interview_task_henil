import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/core/utils/date_helper.dart';
import 'package:interview_task_henil/app/modules/home/home_controller.dart';

class WeeklyCalendarWidget extends GetView<HomeController> {
  const WeeklyCalendarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.white,
      child: GetBuilder<HomeController>(
        id: 'calendar',
        builder: (controller) {
          return Column(
            children: [
              SizedBox(
                height: 90,
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: controller.totalPages,
                  onPageChanged: (index) {
                    final weekDates = controller.getWeekDates(index);
                    // Select the center date (index 3) when swiping
                    controller.selectDate(weekDates[3]);
                  },
                  itemBuilder: (context, pageIndex) {
                    final weekDates = controller.getWeekDates(pageIndex);
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: weekDates.map((date) {
                        return _DayCell(
                          date: date,
                          onTap: () => controller.selectDate(date),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
              const Divider(height: 1),
            ],
          );
        },
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime date;
  final VoidCallback onTap;

  const _DayCell({required this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(() {
      final isSelected = DateHelper.isSameDay(
        date,
        controller.selectedDate.value,
      );
      final isToday = DateHelper.isToday(date);

      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 46,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                DateHelper.formatDayName(date),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? AppTheme.white.withValues(alpha: 0.8)
                      : AppTheme.mutedColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? AppTheme.white : AppTheme.onSurfaceColor,
                ),
              ),
              if (isToday && !isSelected) ...[
                const SizedBox(height: 4),
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
