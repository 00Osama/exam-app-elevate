import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import 'question.dart';

part 'exam_questions.g.dart';

ExamQuestions examQuestionsFromJson(String str) =>
    ExamQuestions.fromJson(json.decode(str));

String examQuestionsToJson(ExamQuestions data) => json.encode(data.toJson());

@JsonSerializable()
class ExamQuestions {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "questions")
  final List<Question> questions;

  ExamQuestions({required this.message, required this.questions});

  factory ExamQuestions.fromJson(Map<String, dynamic> json) =>
      _$ExamQuestionsFromJson(json);

  Map<String, dynamic> toJson() => _$ExamQuestionsToJson(this);
}
