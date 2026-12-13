import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUseCase {
  final ExamRepository _examRepository;
  GetAllSubjectsUseCase(this._examRepository);

  Future<BaseResponse<List<SubjectEntity>>> call() {
    return _examRepository.getAllSubjects();
  }
}
