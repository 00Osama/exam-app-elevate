import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/app_end_points.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_request.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_on_subject_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/questions_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_by_id_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'exam_api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ExamApiClient {
  // injectable uses this factory and resolves Dio from GetIt
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(AppEndPoints.subjects)
  Future<SubjectsResponse> getAllSubjects();

  @GET(AppEndPoints.singleSubject)
  Future<SubjectByIdResponse> getSubjectById(@Path('id') String id);

  @GET(AppEndPoints.exams)
  Future<ExamsOnSubjectResponse> getExamsOnSubject(
    @Query('subject') String subjectId,
  );

  @GET(AppEndPoints.questions)
  Future<QuestionsResponse> getExamQuestions(@Query('exam') String examId);

  @POST(AppEndPoints.checkQuestions)
  Future<CheckAnswersResponse> checkAnswers(
    @Body() CheckAnswersRequest request,
  );
}
