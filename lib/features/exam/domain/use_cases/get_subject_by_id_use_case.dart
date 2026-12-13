import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSbjectByIdUseCase {
  final ExamRepository _examRepository;
  GetSbjectByIdUseCase(this._examRepository);

  Future<BaseResponse<SubjectEntity>> call(String id) {
    return _examRepository.getSubjectById(id);
  }
}
