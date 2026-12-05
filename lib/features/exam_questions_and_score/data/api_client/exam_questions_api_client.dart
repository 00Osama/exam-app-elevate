import 'package:dio/dio.dart';
import 'package:exam_app_elevate/Config/Constants/app_end_points.dart';
import 'package:exam_app_elevate/features/exam_questions_and_score/data/models/exam_questions.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'exam_questions_api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ExamQuestionsApiClient {
  @factoryMethod
  factory ExamQuestionsApiClient(Dio dio) = _ExamQuestionsApiClient;

  @GET(AppEndPoints.questions)
  Future<ExamQuestions> getExamQuestions();
}
