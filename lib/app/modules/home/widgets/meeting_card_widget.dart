import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/core/utils/date_helper.dart';
import 'package:interview_task_henil/app/data/models/meeting_model.dart';
import 'package:interview_task_henil/app/modules/home/home_controller.dart';
import 'package:interview_task_henil/app/routes/app_routes.dart';

class MeetingCardWidget extends StatelessWidget {
  final MeetingModel meeting;

  const MeetingCardWidget({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    final isPast = DateHelper.isPast(meeting.dateTime);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: isPast ? AppTheme.pastMeetingColor : AppTheme.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isPast ? AppTheme.mutedColor : AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meeting.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isPast
                              ? AppTheme.mutedColor
                              : AppTheme.onSurfaceColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: isPast
                                ? AppTheme.mutedColor
                                : AppTheme.primaryColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            DateHelper.formatTime(meeting.dateTime),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: isPast
                                  ? AppTheme.mutedColor
                                  : AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!isPast) ...[
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    color: AppTheme.primaryColor,
                    onPressed: () =>
                        Get.toNamed(AppRoutes.editMeeting, arguments: meeting),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20),
                    color: AppTheme.errorColor,
                    onPressed: () => _showDeleteDialog(context),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                  ),
                ],
              ],
            ),
            if (meeting.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  meeting.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: isPast
                        ? AppTheme.mutedColor
                        : AppTheme.onSurfaceColor.withValues(alpha: 0.7),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    final controller = Get.find<HomeController>();
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Meeting'),
        content: const Text('Are you sure you want to delete this meeting?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteMeeting(meeting.id);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ],
      ),
    );
  }
}
