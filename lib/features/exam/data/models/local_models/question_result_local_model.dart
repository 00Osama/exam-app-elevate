import 'package:exam_app_elevate/features/exam/domain/entity/question_result_entity.dart';

// A question result saved in Hive
class QuestionResultLocalModel {
  final String questionId;
  final String question;
  final List<String> correctAnswers;
  final List<String> incorrectAnswers;

  const QuestionResultLocalModel({
    required this.questionId,
    required this.question,
    required this.correctAnswers,
    required this.incorrectAnswers,
  });

  // Entity to local model, used when saving
  factory QuestionResultLocalModel.fromEntity(QuestionResultEntity entity) {
    return QuestionResultLocalModel(
      questionId: entity.questionId,
      question: entity.question,
      // Lists of strings, Hive saves them as they are
      correctAnswers: entity.correctAnswers,
      incorrectAnswers: entity.incorrectAnswers,
    );
  }

  // Local model to entity, used when reading
  QuestionResultEntity toDomain() {
    return QuestionResultEntity(
      questionId: questionId,
      question: question,
      correctAnswers: correctAnswers,
      incorrectAnswers: incorrectAnswers,
    );
  }
}
