import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<SubjectEntity>> subjectsState;
  final BaseState<SubjectEntity> subjectByIdState;

  const ExamState({
    this.subjectsState = const BaseState(),
    this.subjectByIdState = const BaseState(),
  });

  ExamState copyWith({
    BaseState<List<SubjectEntity>>? subjectsState,
    BaseState<SubjectEntity>? subjectByIdState,
  }) {
    return ExamState(
      subjectsState: subjectsState ?? this.subjectsState,
      subjectByIdState: subjectByIdState ?? this.subjectByIdState,
    );
  }


  @override
  List<Object?> get props => [subjectsState,subjectByIdState];
}
