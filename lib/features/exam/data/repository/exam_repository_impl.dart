import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/config/constants/api_constant.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/local/exam_local_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exam_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answer_request.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_request.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_answers_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_on_subject_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/questions_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_by_id_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_answers_param.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepository)
class ExamRepositoryImpl implements ExamRepository {
  final ExamRemoteDataSource _examRemoteDataSource;
  final ExamLocalDataSource _examLocalDataSource;

  ExamRepositoryImpl(this._examRemoteDataSource, this._examLocalDataSource);
  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects() async {
    //1- get response from data source
    final BaseResponse<SubjectsResponse> response = await _examRemoteDataSource
        .getAllSubjects();

    //2-switch case on success and error
    switch (response) {
      case SuccessBaseResponse<SubjectsResponse>():
        List<SubjectEntity> subjectEntity =
            response.data.subjects
                ?.map((subject) => subject.toDomain())
                .toList() ??
            [];
        return SuccessBaseResponse<List<SubjectEntity>>(data: subjectEntity);

      case ErrorBaseResponse<SubjectsResponse>():
        return ErrorBaseResponse<List<SubjectEntity>>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<BaseResponse<SubjectEntity>> getSubjectById(String id) async {
    final BaseResponse<SubjectByIdResponse> response =
        await _examRemoteDataSource.getSubjectById(id);

    switch (response) {
      case SuccessBaseResponse<SubjectByIdResponse>():
        SubjectEntity subjectEntity = response.data.toDomain();
        return SuccessBaseResponse<SubjectEntity>(data: subjectEntity);
      case ErrorBaseResponse<SubjectByIdResponse>():
        return ErrorBaseResponse<SubjectEntity>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<BaseResponse<List<ExamEntity>>> getExamsOnSubject(
    String subjectId,
  ) async {
    final BaseResponse<ExamsOnSubjectResponse> response =
        await _examRemoteDataSource.getExamsOnSubject(subjectId);

    switch (response) {
      case SuccessBaseResponse<ExamsOnSubjectResponse>():
        List<ExamEntity> examsEntity =
            response.data.exams?.map((exams) => exams.toDomain()).toList() ??
            [];
        return SuccessBaseResponse<List<ExamEntity>>(data: examsEntity);
      case ErrorBaseResponse<ExamsOnSubjectResponse>():
        return ErrorBaseResponse<List<ExamEntity>>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<BaseResponse<List<QuestionEntity>>> getAllQuestions(
    String examId,
  ) async {
    final BaseResponse<QuestionsResponse> response = await _examRemoteDataSource
        .getAllQuestions(examId);

    switch (response) {
      case SuccessBaseResponse<QuestionsResponse>():
        List<QuestionEntity> questionEntity =
            response.data.questions
                ?.map((question) => question.toDomain())
                .toList() ??
            [];
        return SuccessBaseResponse(data: questionEntity);

      case ErrorBaseResponse<QuestionsResponse>():
        return ErrorBaseResponse(errorObj: response.errMessage);
    }
  }

  @override
  Future<BaseResponse<CheckResultEntity>> checkAnswers({
    required CheckAnswersParams param,
  }) async {
    // Map the domain params to the API body
    final CheckAnswersRequest request = CheckAnswersRequest(
      answers: param.selectedAnswers.entries
          .map(
            (question) => CheckAnswerRequest(
              questionId: question.key,
              // More than one answer is sent as one string, like "A3,A1"
              correct: question.value.join(','),
            ),
          )
          .toList(),
      time: param.time,
    );

    final BaseResponse<CheckAnswersResponse> response =
        await _examRemoteDataSource.checkAnswers(request);
    switch (response) {
      case SuccessBaseResponse<CheckAnswersResponse>():
        return SuccessBaseResponse<CheckResultEntity>(
          data: response.data.toDomain(),
        );
      case ErrorBaseResponse<CheckAnswersResponse>():
        return ErrorBaseResponse<CheckResultEntity>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<void> saveExamResult(SavedExamResultEntity result) async {
    try {
      // Entity to local model, then save it in Hive
      await _examLocalDataSource.saveExamResult(
        SavedExamResultLocalModel.fromEntity(result),
      );
    } catch (_) {
      // A failed save must not stop the user from seeing the score,
      // the exam only will not show in the results list
    }
  }

  @override
  Future<BaseResponse<List<SavedExamResultEntity>>> getSavedResults() async {
    try {
      // Get the saved results from Hive
      final List<SavedExamResultLocalModel> results = _examLocalDataSource
          .getSavedResults();

      // Local models to entities
      return SuccessBaseResponse<List<SavedExamResultEntity>>(
        data: results.map((result) => result.toDomain()).toList(),
      );
    } catch (_) {
      // If reading fails, return an error response so the results list can show an error message
      return ErrorBaseResponse<List<SavedExamResultEntity>>.fromErrorMsg(
        ApiConstant.genericErrorMsg,
      );
    }
  }
}
