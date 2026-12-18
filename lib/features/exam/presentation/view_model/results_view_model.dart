import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_saved_results_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/result_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/results_events.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultsViewModel extends Cubit<ResultsState> {
  final GetSavedResultsUseCase _getSavedResultsUseCase;

  ResultsViewModel(this._getSavedResultsUseCase) : super(const ResultsState());

  void onEvent(ResultsEvent event) {
    switch (event) {
      case GetSavedResultsEvent():
        _getSavedResults();
    }
  }

  Future<void> _getSavedResults() async {
    emit(state.copyWith(resultsState: const BaseState(isLoading: true)));

    final BaseResponse<List<SavedExamResultEntity>> response =
        await _getSavedResultsUseCase();

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<List<SavedExamResultEntity>>():
        emit(state.copyWith(resultsState: BaseState(data: response.data)));
      case ErrorBaseResponse<List<SavedExamResultEntity>>():
        emit(
          state.copyWith(
            resultsState: BaseState(errMsg: response.errMessage),
          ),
        );
    }
  }
}