import 'package:exam_app_elevate/config/constants/api_constant.dart';
import 'package:exam_app_elevate/features/exam/data/models/answer_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_model.g.dart';

@JsonSerializable()
class QuestionModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? question;
  final List<AnswerModel>? answers;
  final String? type;
  final String? correct;
  final SubjectModel? subject; // can be null in the API
  final ExamModel? exam;
  final String? createdAt;

  const QuestionModel({
    this.id,
    this.question,
    this.answers,
    this.type,
    this.correct,
    this.subject,
    this.exam,
    this.createdAt,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);

  QuestionEntity toDomain() {
    return QuestionEntity(
      id: id ?? '',
      question: question ?? '',
      answers: answers?.map((answer) => answer.toDomain()).toList() ?? [],
      // Map the API string to the domain enum
      type: switch (type) {
        ApiConstant.multipleChoiceType => QuestionType.multipleChoice,
        _ => QuestionType.singleChoice,
      },
    );
  }
}