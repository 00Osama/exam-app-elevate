import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_all_subjects_use_case.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_exams_on_subject.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExploreViewModel extends Cubit<ExploreState> {
  final GetAllSubjectsUseCase _allSubjectsUseCase;
  final GetExamsOnSubjectUseCase _examsOnSubjectUseCase;

  ExploreViewModel(this._allSubjectsUseCase, this._examsOnSubjectUseCase)
      : super(const ExploreState());

  // The only entry point for the view
  void onEvent(ExploreEvents event) {
    switch (event) {
      case GetAllSubjectsEvent():
        _getAllSubjects();
      case SearchSubjectsEvent():
        emit(state.copyWith(searchQuery: event.query.trim()));
      case GetExamsOnSubjectEvent():
        _getExamsOnSubject(event.subjectId);
    }
  }

  Future<void> _getAllSubjects() async {
    // Start loading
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

  Future<void> _getExamsOnSubject(String subjectId) async {
    // Start loading
    emit(
      state.copyWith(
        examsOnSubjectState: state.examsOnSubjectState.copyWith(
          isLoading: true,
        ),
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
