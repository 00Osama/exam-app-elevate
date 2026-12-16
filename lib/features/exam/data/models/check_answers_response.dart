import 'package:exam_app_elevate/features/exam/data/models/question_result_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_answers_response.g.dart';

@JsonSerializable()
class CheckAnswersResponse {
  final String? message;
  final int? correct;
  final int? wrong;

  // Sent as a string with a percent sign, for example "50%"
  final String? total;

  @JsonKey(name: 'WrongQuestions')
  final List<QuestionResultModel>? wrongQuestions;

  final List<QuestionResultModel>? correctQuestions;

  const CheckAnswersResponse({
    this.message,
    this.correct,
    this.wrong,
    this.total,
    this.wrongQuestions,
    this.correctQuestions,
  });

  CheckResultEntity toDomain() {
    return CheckResultEntity(
      correct: correct ?? 0,
      wrong: wrong ?? 0,
      // The API sends "50%", remove the percent sign and read the number
      percentage: int.tryParse(total?.replaceAll('%', '') ?? '') ?? 0,
      wrongQuestions:
          wrongQuestions?.map((question) => question.toDomain()).toList() ??
          [],
      correctQuestions:
          correctQuestions?.map((question) => question.toDomain()).toList() ??
          [],
    );
  }
  
  factory CheckAnswersResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersResponseFromJson(json);
}