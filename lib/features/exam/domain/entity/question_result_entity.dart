import 'package:equatable/equatable.dart';

class QuestionResultEntity extends Equatable {
  final String questionId;
  final String question;

  // The keys the user chose, empty when the question is correct
  final List<String> incorrectAnswers;

  // The right keys, more than one for multiple choice
  final List<String> correctAnswers;

  const QuestionResultEntity({
    required this.questionId,
    required this.question,
    required this.incorrectAnswers,
    required this.correctAnswers,
  });

  @override
  List<Object?> get props => [
    questionId,
    question,
    incorrectAnswers,
    correctAnswers,
  ];
}