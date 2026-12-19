import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSavedResultsUseCase {
  final ExamRepository _examRepository;

  GetSavedResultsUseCase(this._examRepository);

  Future<BaseResponse<List<SavedExamResultEntity>>> call() {
    return _examRepository.getSavedResults();
  }
}