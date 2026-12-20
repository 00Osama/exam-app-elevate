import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_result_entity.dart';

class CheckResultEntity extends Equatable {
  final int correct;
  final int wrong;

  // The score as a number, for example 50
  final int percentage;

  final List<QuestionResultEntity> wrongQuestions;
  final List<QuestionResultEntity> correctQuestions;

  const CheckResultEntity({
    required this.correct,
    required this.wrong,
    required this.percentage,
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  // The result of every answered question, by question id
  //bec api return the correct answers in list and in correct answers in another list so we need to combine them into one map
  Map<String, QuestionResultEntity> get questionsById => {
    // ... (spread) puts the items of both lists into one new list
    for (final question in [...wrongQuestions, ...correctQuestions])
      // The question id is the key, and the question result is the value
      question.questionId: question,
  };

  @override
  List<Object?> get props => [
    correct,
    wrong,
    percentage,
    wrongQuestions,
    correctQuestions,
  ];
}