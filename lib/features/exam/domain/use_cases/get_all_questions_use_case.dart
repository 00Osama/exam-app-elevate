import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllQuestionsUseCase {
  ExamRepository _examRepository;
  GetAllQuestionsUseCase(this._examRepository);

  Future<BaseResponse<List<QuestionEntity>>> call(String examId) {
    return _examRepository.getAllQuestions(examId);
  }

  
}
