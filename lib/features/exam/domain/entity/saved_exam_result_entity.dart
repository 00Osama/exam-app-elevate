import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';

// One finished exam
class SavedExamResultEntity extends Equatable {
  final String examId;
  final String examTitle;

  // Used to group the exams under their subject in the results list
  final String subjectName;

  // The full exam time in minutes
  final int duration;

  final int numberOfQuestions;

  // The time the user took to finish, in minutes
  final int takenMinutes;

  // Needed to open the results screen with the answers text
  final List<QuestionEntity> questions;

  final CheckResultEntity result;

  const SavedExamResultEntity({
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.duration,
    required this.numberOfQuestions,
    required this.takenMinutes,
    required this.questions,
    required this.result,
  });

  @override
  List<Object?> get props => [
    examId,
    examTitle,
    subjectName,
    duration,
    numberOfQuestions,
    takenMinutes,
    questions,
    result,
  ];
}