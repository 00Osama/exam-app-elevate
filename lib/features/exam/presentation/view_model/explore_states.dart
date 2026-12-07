import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';

class ExploreState extends Equatable {
  final BaseState<List<SubjectEntity>> subjectsState;
  final BaseState<List<ExamEntity>> examsOnSubjectState;
  final String searchQuery;

  const ExploreState({
    this.subjectsState = const BaseState(),
    this.examsOnSubjectState = const BaseState(),
    this.searchQuery = '',
  });

  ExploreState copyWith({
    BaseState<List<SubjectEntity>>? subjectsState,
    BaseState<List<ExamEntity>>? examsOnSubjectState,
    String? searchQuery,
  }) {
    return ExploreState(
      subjectsState: subjectsState ?? this.subjectsState,
      examsOnSubjectState: examsOnSubjectState ?? this.examsOnSubjectState,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  // The subjects whose name contains the search text
  List<SubjectEntity> get filteredSubjects {
    final List<SubjectEntity> subjects = subjectsState.data ?? [];

    if (searchQuery.isEmpty) return subjects;

    final String query = searchQuery.toLowerCase();

    return subjects
        .where((subject) => subject.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  List<Object?> get props => [
    subjectsState,
    examsOnSubjectState,
    searchQuery,
  ];
}
