import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task_henil/app/core/theme/app_theme.dart';
import 'package:interview_task_henil/app/routes/app_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Meeting App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
    );
  }
}
