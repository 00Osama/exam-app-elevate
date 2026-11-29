import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';

class ExamState extends Equatable {
  final BaseState examsState;

  const ExamState({this.examsState = const BaseState()});

  @override
  List<Object?> get props => [examsState];
}