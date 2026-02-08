import 'package:get/get.dart';
import 'package:interview_task_henil/app/modules/auth/login_view.dart';
import 'package:interview_task_henil/app/modules/auth/auth_binding.dart';
import 'package:interview_task_henil/app/modules/auth/complete_profile_view.dart';
import 'package:interview_task_henil/app/modules/auth/register_view.dart';
import 'package:interview_task_henil/app/modules/home/home_binding.dart';
import 'package:interview_task_henil/app/modules/home/home_view.dart';
import 'package:interview_task_henil/app/modules/meeting/add_edit_meeting_view.dart';
import 'package:interview_task_henil/app/modules/meeting/meeting_binding.dart';
import 'package:interview_task_henil/app/modules/splash/splash_binding.dart';
import 'package:interview_task_henil/app/modules/splash/splash_view.dart';
import 'package:interview_task_henil/app/routes/app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.completeProfile,
      page: () => const CompleteProfileView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.addMeeting,
      page: () => const AddEditMeetingView(),
      binding: MeetingBinding(),
    ),
    GetPage(
      name: AppRoutes.editMeeting,
      page: () => const AddEditMeetingView(),
      binding: MeetingBinding(),
    ),
  ];
}
