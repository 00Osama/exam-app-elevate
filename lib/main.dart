import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/config/hive/hive_boxes.dart';
import 'package:exam_app_elevate/config/hive/hive_registrar.g.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_router.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/theme/app_light_theme.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 1. Tell Hive where to save its files on the device
  await Hive.initFlutter();
  // 2. Register all the generated adapters, so Hive knows our models
  Hive.registerAdapters();
  // 3. Open the box once, it reads the saved results into memory
  await Hive.openBox<SavedExamResultLocalModel>(HiveBoxes.examResults);

  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
