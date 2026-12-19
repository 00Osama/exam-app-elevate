import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/saved_exam_result_entity.dart';

class ResultsState extends Equatable {
  final BaseState<List<SavedExamResultEntity>> resultsState;

  const ResultsState({this.resultsState = const BaseState()});

  ResultsState copyWith({
    BaseState<List<SavedExamResultEntity>>? resultsState,
  }) {
    return ResultsState(resultsState: resultsState ?? this.resultsState);
  }

  // The saved results grouped by subject name, like Math: [Algebra, ...]
  // loops on each result and adds it to the list of its subject name so each subject has list of results, 
  //creating a new list if the subject name is not yet in the map
  Map<String, List<SavedExamResultEntity>> get resultsBySubject {
    final Map<String, List<SavedExamResultEntity>> groups = {};

    for (final SavedExamResultEntity result in resultsState.data ?? []) {
      // Add an empty list for a new subject, then add the result to it
      groups.putIfAbsent(result.subjectName, () => []).add(result);
    }

    return groups;
  }

  @override
  List<Object?> get props => [resultsState];
}