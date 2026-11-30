import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exam_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepository)
class ExamRepositoryImpl implements ExamRepository {
  final ExamRemoteDataSource _examRemoteDataSource;
  ExamRepositoryImpl(this._examRemoteDataSource);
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
}
