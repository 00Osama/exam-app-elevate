import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';

abstract interface class ExamRepository {
  Future <BaseResponse<List<SubjectEntity>>> getAllSubjects();
  Future <BaseResponse<SubjectEntity>> getSubjectById(String id);
  Future <BaseResponse<List<ExamEntity>>> getExamsOnSubject(String subjectId);
  Future<BaseResponse<List<QuestionEntity>>> getAllQuestions(String examId);
}