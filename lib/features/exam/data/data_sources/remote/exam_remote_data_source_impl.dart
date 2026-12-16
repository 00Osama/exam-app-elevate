import 'package:exam_app_elevate/config/api_calls/safe_api_call.dart';
import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/api_client/exam_api_client.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exam_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_request.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_on_subject_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/questions_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_by_id_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRemoteDataSource)
class ExamRemoteDataSourceimpl implements ExamRemoteDataSource {
  final ExamApiClient _apiClient;
  ExamRemoteDataSourceimpl(this._apiClient);
  @override
  Future<BaseResponse<SubjectsResponse>> getAllSubjects() {
    return safeApiCall(() => _apiClient.getAllSubjects());
  }

  @override
  Future<BaseResponse<SubjectByIdResponse>> getSubjectById(String id) {
   return safeApiCall(() => _apiClient.getSubjectById(id));
  }

  @override
  Future<BaseResponse<ExamsOnSubjectResponse>> getExamsOnSubject(String subjectId) {
  return safeApiCall(()=>_apiClient.getExamsOnSubject(subjectId));
  }

  @override
  Future<BaseResponse<QuestionsResponse>> getAllQuestions(String examId) {
   return safeApiCall(()=>_apiClient.getExamQuestions(examId));
  }

  @override
  Future<BaseResponse<CheckAnswersResponse>> checkAnswers(CheckAnswersRequest request) {
    return safeApiCall(()=> _apiClient.checkAnswers(request));
  }


}
