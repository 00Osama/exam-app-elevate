import 'package:exam_app_elevate/features/exam/data/models/question_result_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_answers_response.g.dart';

@JsonSerializable()
class CheckAnswersResponse {
  final String? message;
  final int? correct;
  final int? wrong;

  // Sent as a string with a percent sign, like "50%" or "33.33%"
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

  factory CheckAnswersResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersResponseFromJson(json);

  CheckResultEntity toDomain() {
    return CheckResultEntity(
      correct: correct ?? 0,
      wrong: wrong ?? 0,
      // Read the number as a decimal then round it, "33.33%" becomes 33
      percentage:
       // double.tryParse reads decimals like "33.33",
      // then round() turns it into a whole number
          double.tryParse(total?.replaceAll('%', '') ?? '')?.round() ?? 0,
      wrongQuestions:
          wrongQuestions?.map((question) => question.toDomain()).toList() ?? [],
      correctQuestions:
          correctQuestions?.map((question) => question.toDomain()).toList() ??
          [],
    );
  }
}
