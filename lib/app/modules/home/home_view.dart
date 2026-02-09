import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/services/connectivity_service.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/modules/home/home_controller.dart';
import 'package:interview_task_henil/app/modules/home/widgets/meeting_list_widget.dart';
import 'package:interview_task_henil/app/modules/home/widgets/weekly_calendar_widget.dart';
import 'package:interview_task_henil/app/routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Meeting App'),
            Text("@${controller.userName}"),
          ],
        ),
        centerTitle: false,
        actions: [
          if (kDebugMode)
            Obx(() {
              final connectivity = Get.find<ConnectivityService>();
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Icon(
                  connectivity.isConnected.value
                      ? Icons.cloud_done_outlined
                      : Icons.cloud_off_outlined,
                  color: connectivity.isConnected.value
                      ? AppTheme.successColor
                      : AppTheme.errorColor,
                  size: 20,
                ),
              );
            }),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          const WeeklyCalendarWidget(),
          const Expanded(child: MeetingListWidget()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addMeeting),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              controller.signOut();
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ],
      ),
    );
  }
}
