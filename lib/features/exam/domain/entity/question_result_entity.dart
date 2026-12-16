import 'package:equatable/equatable.dart';

class QuestionResultEntity extends Equatable {
  final String questionId;
  final String question;

  // The answer the user chose, null when the question is correct
  final String? incorrectAnswer;

  final String correctAnswer;

  const QuestionResultEntity({
    required this.questionId,
    required this.question,
    required this.correctAnswer,
    this.incorrectAnswer,
  });

  @override
  List<Object?> get props => [
    questionId,
    question,
    incorrectAnswer,
    correctAnswer,
  ];
}