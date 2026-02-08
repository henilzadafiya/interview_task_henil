import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/core/utils/validators.dart';
import 'package:interview_task_henil/app/core/widgets/custom_text_field.dart';
import 'package:interview_task_henil/app/modules/meeting/meeting_controller.dart';

class AddEditMeetingView extends GetView<MeetingController> {
  const AddEditMeetingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.isEditing ? 'Edit Meeting' : 'Add Meeting'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: controller.titleController,
                label: 'Title',
                hint: 'Enter meeting title',
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.title),
                validator: Validators.validateMeetingTitle,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.descriptionController,
                label: 'Description',
                hint: 'Enter meeting description',
                maxLines: 4,
                prefixIcon: const Icon(Icons.description_outlined),
                validator: Validators.validateMeetingDescription,
              ),
              const SizedBox(height: 24),
              const Text(
                'Date',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 6),
              Obx(
                () => InkWell(
                  onTap: () => controller.pickDate(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          color: AppTheme.mutedColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          controller.dateDisplayText,
                          style: TextStyle(
                            fontSize: 16,
                            color: controller.selectedDate.value == null
                                ? AppTheme.mutedColor
                                : AppTheme.onSurfaceColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Time',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 6),
              Obx(
                () => InkWell(
                  onTap: () => controller.pickTime(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: AppTheme.mutedColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          controller.timeDisplayText,
                          style: TextStyle(
                            fontSize: 16,
                            color: controller.selectedTime.value == null
                                ? AppTheme.mutedColor
                                : AppTheme.onSurfaceColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.saveMeeting,
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.white,
                          ),
                        )
                      : Text(controller.isEditing ? 'Update Meeting' : 'Save Meeting'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
