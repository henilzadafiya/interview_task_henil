import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/utils/app_snackbar.dart';
import 'package:interview_task_henil/app/data/models/meeting_model.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';
import 'package:interview_task_henil/app/data/repositories/meeting_repository.dart';
import 'package:interview_task_henil/app/routes/app_routes.dart';

class HomeController extends GetxController {
  final MeetingRepository _meetingRepository = Get.find<MeetingRepository>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final selectedDate = DateTime.now().obs;
  final meetings = <MeetingModel>[].obs;
  final isLoading = false.obs;

  late PageController pageController;
  StreamSubscription<List<MeetingModel>>? _meetingSubscription;

  late List<DateTime> allDates;

  String get userId => _authRepository.currentUser?.uid ?? '';
  String get userName => _authRepository.currentUser?.displayName ?? '';

  @override
  void onInit() {
    super.onInit();
    _buildDateList();
    pageController = PageController(initialPage: 1);
    _listenToMeetings();
    ever(selectedDate, (_) => _listenToMeetings());
  }

  void _buildDateList() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final startOfRange = today.subtract(const Duration(days: 10));

    allDates = List.generate(21, (i) => startOfRange.add(Duration(days: i)));
    update(['calendar']);
  }

  List<DateTime> getWeekDates(int pageIndex) {
    final start = pageIndex * 7;
    return allDates.sublist(start, start + 7);
  }

  int get totalPages => 3;

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void _listenToMeetings() {
    _meetingSubscription?.cancel();
    if (userId.isEmpty) return;

    isLoading.value = true;
    _meetingSubscription = _meetingRepository
        .getMeetingsByDate(userId, selectedDate.value)
        .listen(
          (data) {
            meetings.value = data;
            isLoading.value = false;
          },
          onError: (error) {
            isLoading.value = false;
            AppSnackbar.showError(
              title: 'Error',
              message: 'Failed to load meetings',
            );
          },
        );
  }

  Future<void> deleteMeeting(String meetingId) async {
    try {
      await _meetingRepository.deleteMeeting(userId, meetingId);
      AppSnackbar.showSuccess(
        title: 'Deleted',
        message: 'Meeting deleted successfully',
      );
    } catch (e) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Failed to delete meeting',
      );
    }
  }

  Future<void> signOut() async {
    try {
      await _authRepository.signOut();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Failed to sign out',
      );
    }
  }

  @override
  void onClose() {
    _meetingSubscription?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
