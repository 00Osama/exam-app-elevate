import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/config/constants/api_constant.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_answers_param.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckAnswersUseCase {
  final ExamRepository _examRepository;

  CheckAnswersUseCase(this._examRepository);

  Future<BaseResponse<CheckResultEntity>> call({
    required List<QuestionEntity> questions,
    required Map<String, List<String>> selectedAnswers,
    required int time,
  }) {
    // Send every question, unanswered ones get a placeholder
    // so they are counted as wrong in the total result
    final Map<String, List<String>> answers = {
      for (final question in questions)
        question.id: (selectedAnswers[question.id]?.isNotEmpty ?? false)
            ? selectedAnswers[question.id]!
            : [ApiConstant.unansweredValue],
    };

    return _examRepository.checkAnswers(
      param: CheckAnswersParams(selectedAnswers: answers, time: time),
    );
  }
}