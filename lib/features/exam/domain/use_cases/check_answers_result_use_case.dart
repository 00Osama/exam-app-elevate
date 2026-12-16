import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_answers_param.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckAnswersResultUseCase {
  ExamRepository _examRepository;
  CheckAnswersResultUseCase(this._examRepository);

  Future<BaseResponse<CheckResultEntity>> call(CheckAnswersParams param) {
    return _examRepository.checkAnswers(param: param);
  }
}
