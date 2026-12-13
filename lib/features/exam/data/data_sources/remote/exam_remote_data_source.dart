import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_on_subject_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_by_id_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';

abstract interface class ExamRemoteDataSource {
  Future<BaseResponse<SubjectsResponse>> getAllSubjects();
  Future<BaseResponse<SubjectByIdResponse>> getSubjectById(String id);
  Future<BaseResponse<ExamsOnSubjectResponse>> getExamsOnSubject(
    String subjectId,
  );
}
