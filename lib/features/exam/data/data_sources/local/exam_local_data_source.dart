import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';

abstract interface class ExamLocalDataSource{
 // Saves the result, it replaces the old result of the same exam
  Future<void> saveExamResult(SavedExamResultLocalModel result);

  // Returns every saved result
  List<SavedExamResultLocalModel> getSavedResults();
}