import 'package:get/get.dart';
import 'package:interview_task_henil/app/data/providers/auth_provider.dart';
import 'package:interview_task_henil/app/data/providers/meeting_provider.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';
import 'package:interview_task_henil/app/data/repositories/meeting_repository.dart';
import 'package:interview_task_henil/app/modules/meeting/meeting_controller.dart';

class MeetingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FirebaseAuthProvider());
    Get.lazyPut(() => MeetingProvider());
    Get.lazyPut(() => AuthRepository(Get.find<FirebaseAuthProvider>()));
    Get.lazyPut(() => MeetingRepository(Get.find<MeetingProvider>()));
    Get.lazyPut(() => MeetingController());
  }
}
