import 'package:exam_app_elevate/config/hive/hive_boxes.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

// Registers the Hive boxes in DI, because they are not our classes
@module
abstract class HiveModule {
  // The box is opened in main, so here we only get it.
  // lazySingleton: one box for the whole app, created on first use
  @lazySingleton
  Box<SavedExamResultLocalModel> get examResultsBox =>
      Hive.box<SavedExamResultLocalModel>(HiveBoxes.examResults);
}