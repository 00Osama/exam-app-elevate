import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_request.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_on_subject_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/questions_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_by_id_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';

abstract interface class ExamRemoteDataSource{
Future<BaseResponse<SubjectsResponse>> getAllSubjects();
Future<BaseResponse<SubjectByIdResponse>> getSubjectById(String id );
Future<BaseResponse<ExamsOnSubjectResponse>> getExamsOnSubject(String subjectId);
Future<BaseResponse<QuestionsResponse>> getAllQuestions(String examId);
Future<BaseResponse<CheckAnswersResponse>> checkAnswers(CheckAnswersRequest request);
}