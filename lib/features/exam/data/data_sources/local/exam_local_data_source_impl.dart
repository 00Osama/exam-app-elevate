import 'package:exam_app_elevate/config/hive/hive_boxes.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/local/exam_local_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamLocalDataSource)
class ExamLocalDataSourceImpl implements ExamLocalDataSource {
  // The box is already opened in main, so we only get it here
  Box<SavedExamResultLocalModel> get _box =>
      Hive.box<SavedExamResultLocalModel>(HiveBoxes.examResults);

  @override
  Future<void> saveExamResult(SavedExamResultLocalModel result) {
    // The exam id is the key, so solving the same exam again
    // replaces its old result and if not solved before, it adds a new result
    return _box.put(result.examId, result);
  }

  @override
  List<SavedExamResultLocalModel> getSavedResults() {
    return _box.values.toList();
  }
}