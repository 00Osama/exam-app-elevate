import 'package:exam_app_elevate/features/exam/data/data_sources/local/exam_local_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamLocalDataSource)
class ExamLocalDataSourceImpl implements ExamLocalDataSource {
   // The box comes from DI, the class does not get it by itself
  final Box<SavedExamResultLocalModel> _box;

  ExamLocalDataSourceImpl(this._box);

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