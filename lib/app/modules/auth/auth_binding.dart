import 'package:get/get.dart';
import 'package:interview_task_henil/app/data/providers/auth_provider.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';
import 'package:interview_task_henil/app/modules/auth/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FirebaseAuthProvider());
    Get.lazyPut(() => AuthRepository(Get.find<FirebaseAuthProvider>()));
    Get.lazyPut(() => AuthController());
  }
}
