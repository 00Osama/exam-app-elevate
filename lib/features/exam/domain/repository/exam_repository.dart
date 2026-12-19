import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_answers_param.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';

abstract interface class ExamRepository {
  Future <BaseResponse<List<SubjectEntity>>> getAllSubjects();
  Future <BaseResponse<SubjectEntity>> getSubjectById(String id);
  Future <BaseResponse<List<ExamEntity>>> getExamsOnSubject(String subjectId);
  Future<BaseResponse<List<QuestionEntity>>> getAllQuestions(String examId);
  Future<BaseResponse<CheckResultEntity>> checkAnswers({required CheckAnswersParams param});
    // Saves the finished exam, so it shows later in the results list
    // Returns nothing, a failed save must not stop the user from seeing the score
  Future<void> saveExamResult(SavedExamResultEntity result);
  // Returns every saved exam result
  // Returns BaseResponse so the results list can show an error if reading fails, like the API calls
  Future<BaseResponse<List<SavedExamResultEntity>>> getSavedResults();
}