import 'package:exam_app_elevate/features/exam/data/models/local_models/answer_local_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';

// A question saved in Hive
class QuestionLocalModel {
  final String id;
  final String question;
  final List<AnswerLocalModel> answers;
  // The enum name, like "singleChoice", so Hive saves it as a string
  final String type;

  const QuestionLocalModel({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
  });

  // Entity to local model, used when saving
  factory QuestionLocalModel.fromEntity(QuestionEntity entity) {
    return QuestionLocalModel(
      id: entity.id,
      question: entity.question,
      // Convert every answer entity to a local model
      answers: entity.answers
          .map((answer) => AnswerLocalModel.fromEntity(answer))
          .toList(),
      // QuestionType.singleChoice becomes "singleChoice"
      type: entity.type.name,
    );
  }

  // Local model to entity, used when reading
  QuestionEntity toDomain() {
    return QuestionEntity(
      id: id,
      question: question,
      answers: answers.map((answer) => answer.toDomain()).toList(),
      // "singleChoice" becomes QuestionType.singleChoice
      type: QuestionType.values.byName(type),
    );
  }
}