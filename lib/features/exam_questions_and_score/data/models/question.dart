import 'package:json_annotation/json_annotation.dart';

import 'answer.dart';
import 'exam.dart';
import 'subject.dart';

part 'question.g.dart';

@JsonSerializable()
class Question {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "question")
  final String question;
  @JsonKey(name: "answers")
  final List<Answer> answers;
  @JsonKey(name: "type")
  final String type;
  @JsonKey(name: "correct")
  final String correct;
  @JsonKey(name: "subject")
  final Subject subject;
  @JsonKey(name: "exam")
  final Exam exam;
  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  Question({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correct,
    required this.subject,
    required this.exam,
    required this.createdAt,
  });

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionToJson(this);
}
