import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<SubjectEntity>> subjectsState;
  final BaseState<SubjectEntity> subjectByIdState;
    final BaseState<List<ExamEntity>> examsOnSubjectState;


  const ExamState({
    this.subjectsState = const BaseState(),
    this.subjectByIdState = const BaseState(),
    this.examsOnSubjectState = const BaseState()
  });

  ExamState copyWith({
    BaseState<List<SubjectEntity>>? subjectsState,
    BaseState<SubjectEntity>? subjectByIdState,
    BaseState<List<ExamEntity>>? examOnSubjectState,
  }) {
    return ExamState(
      subjectsState: subjectsState ?? this.subjectsState,
      subjectByIdState: subjectByIdState ?? this.subjectByIdState,
      examsOnSubjectState: examOnSubjectState ?? this.examsOnSubjectState,
    );
  }


  @override
  List<Object?> get props => [subjectsState,subjectByIdState , examsOnSubjectState];
}
