import 'package:exam_app_elevate/features/exam/data/models/local_models/check_result_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/question_local_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';

// One finished exam saved in Hive, shown later in the results list
class SavedExamResultLocalModel {
  final String examId;
  final String examTitle;
  final String subjectName;
  final int duration;
  final int numberOfQuestions;
  final int takenMinutes;
  final List<QuestionLocalModel> questions;
  final CheckResultLocalModel result;

  const SavedExamResultLocalModel({
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.duration,
    required this.numberOfQuestions,
    required this.takenMinutes,
    required this.questions,
    required this.result,
  });

  // Entity to local model, used when saving
  factory SavedExamResultLocalModel.fromEntity(SavedExamResultEntity entity) {
    return SavedExamResultLocalModel(
      examId: entity.examId,
      examTitle: entity.examTitle,
      subjectName: entity.subjectName,
      duration: entity.duration,
      numberOfQuestions: entity.numberOfQuestions,
      takenMinutes: entity.takenMinutes,
      // Each question converts its own answers
      questions: entity.questions
          .map((question) => QuestionLocalModel.fromEntity(question))
          .toList(),
      // The result converts its own question results
      result: CheckResultLocalModel.fromEntity(entity.result),
    );
  }

  // Local model to entity, used when reading
  SavedExamResultEntity toDomain() {
    return SavedExamResultEntity(
      examId: examId,
      examTitle: examTitle,
      subjectName: subjectName,
      duration: duration,
      numberOfQuestions: numberOfQuestions,
      takenMinutes: takenMinutes,
      questions: questions.map((question) => question.toDomain()).toList(),
      result: result.toDomain(),
    );
  }
}