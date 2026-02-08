import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/core/utils/validators.dart';
import 'package:interview_task_henil/app/core/widgets/custom_text_field.dart';
import 'package:interview_task_henil/app/modules/auth/auth_controller.dart';

class CompleteProfileView extends GetView<AuthController> {
  const CompleteProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.profileFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 48),
                const Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.onSurfaceColor,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'We need a few more details to set up your account',
                  style: TextStyle(fontSize: 16, color: AppTheme.mutedColor),
                ),
                const SizedBox(height: 40),
                CustomTextField(
                  controller: controller.profileNameController,
                  label: 'Full Name',
                  hint: 'Enter your full name',
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(Icons.person_outline),
                  validator: Validators.validateName,
                ),
                const SizedBox(height: 32),
                Obx(
                  () => ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.completeProfile,
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppTheme.white,
                            ),
                          )
                        : const Text('Continue'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
