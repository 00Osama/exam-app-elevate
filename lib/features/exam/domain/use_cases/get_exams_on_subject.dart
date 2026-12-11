import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repository/exam_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamsOnSubjectUseCase {
  final ExamRepository _examRepository;
  GetExamsOnSubjectUseCase(this._examRepository);
  
  Future<BaseResponse<List<ExamEntity>>> call(String subjectId){
    return _examRepository.getExamsOnSubject(subjectId);

  }
}