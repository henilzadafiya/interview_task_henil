import 'package:get/get.dart';
import 'package:interview_task_henil/app/data/providers/auth_provider.dart';
import 'package:interview_task_henil/app/data/repositories/auth_repository.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FirebaseAuthProvider());
    Get.lazyPut(() => AuthRepository(Get.find<FirebaseAuthProvider>()));
  }
}
