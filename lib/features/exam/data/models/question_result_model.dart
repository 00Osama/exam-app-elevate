import 'package:exam_app_elevate/features/exam/domain/entity/question_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_result_model.g.dart';

// A question in the check result, used for both correct and wrong questions
@JsonSerializable()
class QuestionResultModel {
  @JsonKey(name: 'QID')
  final String? questionId;

  @JsonKey(name: 'Question')
  final String? question;

  // Only sent for wrong questions
  @JsonKey(name: 'inCorrectAnswer')
  final String? incorrectAnswer;

  // More than one answer comes as one string, like "A3,A1"
  final String? correctAnswer;

  // Sent empty for now, the shape is not known yet
  final Map<String, dynamic>? answers;

  const QuestionResultModel({
    this.questionId,
    this.question,
    this.incorrectAnswer,
    this.correctAnswer,
    this.answers,
  });

  factory QuestionResultModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionResultModelFromJson(json);

    QuestionResultEntity toDomain() {
    return QuestionResultEntity(
      questionId: questionId ?? '',
      question: question ?? '',
      // Split "A3,A1" into a list of keys
      incorrectAnswers: incorrectAnswer?.split(',') ?? [],
      correctAnswers: correctAnswer?.split(',') ?? [],
    );
  }
}
