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

  @override
  List<Object?> get props => [
    correct,
    wrong,
    percentage,
    wrongQuestions,
    correctQuestions,
  ];
}