import 'package:exam_app_elevate/features/exam/data/models/local_models/question_result_local_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';

// The check result of an exam, saved in Hive
class CheckResultLocalModel {
  final int correct;
  final int wrong;
  final int percentage;
  final List<QuestionResultLocalModel> wrongQuestions;
  final List<QuestionResultLocalModel> correctQuestions;

  const CheckResultLocalModel({
    required this.correct,
    required this.wrong,
    required this.percentage,
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  // Entity to local model, used when saving
  factory CheckResultLocalModel.fromEntity(CheckResultEntity entity) {
    return CheckResultLocalModel(
      correct: entity.correct,
      wrong: entity.wrong,
      percentage: entity.percentage,
      // Convert every question result entity to a local model
      wrongQuestions: entity.wrongQuestions
          .map((question) => QuestionResultLocalModel.fromEntity(question))
          .toList(),
      correctQuestions: entity.correctQuestions
          .map((question) => QuestionResultLocalModel.fromEntity(question))
          .toList(),
    );
  }

  // Local model to entity, used when reading
  CheckResultEntity toDomain() {
    return CheckResultEntity(
      correct: correct,
      wrong: wrong,
      percentage: percentage,
      wrongQuestions: wrongQuestions
          .map((question) => question.toDomain())
          .toList(),
      correctQuestions: correctQuestions
          .map((question) => question.toDomain())
          .toList(),
    );
  }
}