import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_all_subjects_use_case.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_exams_on_subject.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_subject_by_id_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamViewModel extends Cubit<ExamState> {
  final GetAllSubjectsUseCase _allSubjectsUseCase;
  final GetSbjectByIdUseCase _getSubjectByIdUseCase;
  final GetExamsOnSubjectUseCase _examsOnSubjectUseCase;
  ExamViewModel(
    this._allSubjectsUseCase,
    this._getSubjectByIdUseCase,
    this._examsOnSubjectUseCase,
  ) : super(const ExamState());
  void onEvent(ExamEvents event) {
    switch (event) {
      case GetAllSubjectsEvent():
        _getAllSubjects();
      case GetSubjectsByIdEvent():
          _getSubjectById(event.id);
      case SearchSubjectsEvent():
        emit(state.copyWith(searchQuery: event.query.trim()));
      case GetExamsOnSubjectEvent():
        _getExamsOnSubject(event.subjectId);
    }
  }

  Future<void> _getAllSubjects() async {
    //start loading
    emit(
      state.copyWith(
        subjectsState: state.subjectsState.copyWith(isLoading: true),
      ),
    );
    final BaseResponse<List<SubjectEntity>> apiResult =
        await _allSubjectsUseCase();

    if (isClosed) return;

    switch (apiResult) {
      case SuccessBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: state.subjectsState.copyWith(
              isLoading: false,
              data: apiResult.data,
            ),
          ),
        );

      case ErrorBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: state.subjectsState.copyWith(
              isLoading: false,
              errMsg: apiResult.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _getSubjectById(String id) async {
    //start loading
    emit(
      state.copyWith(
        subjectByIdState: state.subjectByIdState.copyWith(isLoading: true),
      ),
    );
    final BaseResponse<SubjectEntity> apiResult = await _getSubjectByIdUseCase(
      id,
    );

    if (isClosed) return;

    switch (apiResult) {
      case SuccessBaseResponse<SubjectEntity>():
        emit(
          state.copyWith(
            subjectByIdState: state.subjectByIdState.copyWith(
              isLoading: false,
              data: apiResult.data,
            ),
          ),
        );
      case ErrorBaseResponse<SubjectEntity>():
        emit(
          state.copyWith(
            subjectByIdState: state.subjectByIdState.copyWith(
              isLoading: false,
              errMsg: apiResult.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _getExamsOnSubject(String subjectId) async {
    emit(
      state.copyWith(
        examsOnSubjectState: state.examsOnSubjectState.copyWith(isLoading: true),
      ),
    );
    final BaseResponse<List<ExamEntity>> apiResult =
        await _examsOnSubjectUseCase(subjectId);

    if (isClosed) return;

    switch (apiResult) {
      case SuccessBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            examsOnSubjectState: state.examsOnSubjectState.copyWith(
              isLoading: false,
              data: apiResult.data,
            ),
          ),
        );
      case ErrorBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            examsOnSubjectState: state.examsOnSubjectState.copyWith(
              isLoading: false,
              errMsg: apiResult.errMessage,
            ),
          ),
        );
    }
  }
}
