import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/utils/date_helper.dart';
import 'package:interview_task_henil/app/data/models/meeting_model.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';
import 'package:interview_task_henil/app/data/repositories/meeting_repository.dart';
import 'package:interview_task_henil/app/core/utils/app_snackbar.dart';

class MeetingController extends GetxController {
  final MeetingRepository _meetingRepository = Get.find<MeetingRepository>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final selectedDate = Rx<DateTime?>(null);
  final selectedTime = Rx<TimeOfDay?>(null);
  final isLoading = false.obs;

  MeetingModel? editingMeeting;
  bool get isEditing => editingMeeting != null;

  String get userId => _authRepository.currentUser?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is MeetingModel) {
      editingMeeting = args;
      titleController.text = args.title;
      descriptionController.text = args.description;
      selectedDate.value = args.dateTime;
      selectedTime.value = TimeOfDay.fromDateTime(args.dateTime);
    }
  }

  String get dateDisplayText {
    if (selectedDate.value == null) return 'Select Date';
    return DateHelper.formatDisplayDate(selectedDate.value!);
  }

  String get timeDisplayText {
    if (selectedTime.value == null) return 'Select Time';
    final hour = selectedTime.value?.hourOfPeriod == 0
        ? 12
        : selectedTime.value!.hourOfPeriod;
    final minute = selectedTime.value?.minute.toString().padLeft(2, '0');
    final period = selectedTime.value?.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  Future<void> pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),
    );
    if (picked != null) {
      selectedTime.value = picked;
    }
  }

  Future<void> saveMeeting() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedDate.value == null) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please select a date',
      );
      return;
    }

    if (selectedTime.value == null) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please select a time',
      );
      return;
    }

    final dateTime = DateTime(
      selectedDate.value!.year,
      selectedDate.value!.month,
      selectedDate.value!.day,
      selectedTime.value!.hour,
      selectedTime.value!.minute,
    );

    isLoading.value = true;
    try {
      if (isEditing) {
        await _meetingRepository
            .updateMeeting(
              userId: userId,
              meeting: editingMeeting!,
              title: titleController.text.trim(),
              description: descriptionController.text.trim(),
              dateTime: dateTime,
            )
            .timeout(const Duration(seconds: 3), onTimeout: () {});
        Get.back();
        AppSnackbar.showSuccess(
          title: 'Updated',
          message: 'Meeting updated successfully',
        );
      } else {
        await _meetingRepository
            .addMeeting(
              userId: userId,
              title: titleController.text.trim(),
              description: descriptionController.text.trim(),
              dateTime: dateTime,
            )
            .timeout(const Duration(seconds: 3), onTimeout: () {});
        Get.back();
        AppSnackbar.showSuccess(
          title: 'Created',
          message: 'Meeting created successfully',
        );
      }
    } catch (e) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Failed to save meeting',
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
