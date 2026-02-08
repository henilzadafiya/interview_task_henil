import 'package:get/get.dart';
import 'package:interview_task_henil/splash_screen.dart';

class Routes {
  static const String splash = '/splash';

  List<GetPage<dynamic>> pages = [
    GetPage<dynamic>(name: splash, page: () => SplashScreen()),
  ];
}
