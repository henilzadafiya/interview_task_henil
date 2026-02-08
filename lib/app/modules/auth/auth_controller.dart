import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/utils/app_snackbar.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';
import 'package:interview_task_henil/app/routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final loginFormKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  final registerFormKey = GlobalKey<FormState>();
  final registerNameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerPasswordController = TextEditingController();
  final registerConfirmPasswordController = TextEditingController();

  final profileFormKey = GlobalKey<FormState>();
  final profileNameController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await _authRepository.signInWithEmail(
        loginEmailController.text.trim(),
        loginPasswordController.text,
      );
      Get.offAllNamed(AppRoutes.home);
    } on Exception catch (e) {
      _showError(_getAuthErrorMessage(e.toString()));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await _authRepository.signUpWithEmail(
        name: registerNameController.text.trim(),
        email: registerEmailController.text.trim(),
        password: registerPasswordController.text,
      );
      Get.offAllNamed(AppRoutes.home);
    } on Exception catch (e) {
      _showError(_getAuthErrorMessage(e.toString()));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    try {
      final user = await _authRepository.signInWithGoogle();
      if (user == null) {
        isLoading.value = false;
        return;
      }

      if (user.profileComplete) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        profileNameController.text = user.displayName;
        Get.offAllNamed(AppRoutes.completeProfile);
      }
    } on Exception catch (e) {
      _showError(_getAuthErrorMessage(e.toString()));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> completeProfile() async {
    if (!profileFormKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await _authRepository.completeProfile(
        name: profileNameController.text.trim(),
      );
      Get.offAllNamed(AppRoutes.home);
    } on Exception catch (e) {
      _showError(_getAuthErrorMessage(e.toString()));
    } finally {
      isLoading.value = false;
    }
  }

  String _getAuthErrorMessage(String error) {
    if (error.contains('user-not-found')) {
      return 'No account found with this email';
    } else if (error.contains('wrong-password')) {
      return 'Incorrect password';
    } else if (error.contains('email-already-in-use')) {
      return 'An account already exists with this email';
    } else if (error.contains('weak-password')) {
      return 'Password is too weak';
    } else if (error.contains('invalid-email')) {
      return 'Invalid email address';
    } else if (error.contains('invalid-credential')) {
      return 'Invalid email or password';
    } else if (error.contains('too-many-requests')) {
      return 'Too many attempts. Please try again later';
    } else if (error.contains('network-request-failed')) {
      return 'Network error. Please check your connection';
    }
    return 'An error occurred. Please try again';
  }

  void _showError(String message) {
    AppSnackbar.showError(
      title: 'Error',
      message: message,
    );
  }

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    registerNameController.dispose();
    registerEmailController.dispose();
    registerPasswordController.dispose();
    registerConfirmPasswordController.dispose();
    profileNameController.dispose();
    super.onClose();
  }
}
