// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_questions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamQuestions _$ExamQuestionsFromJson(Map<String, dynamic> json) =>
    ExamQuestions(
      message: json['message'] as String,
      questions: (json['questions'] as List<dynamic>)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExamQuestionsToJson(ExamQuestions instance) =>
    <String, dynamic>{
      'message': instance.message,
      'questions': instance.questions,
    };
