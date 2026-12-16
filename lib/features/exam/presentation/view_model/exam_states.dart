import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<QuestionEntity>> questionsState;
  final BaseState<CheckResultEntity> checkResultState;
  final int currentIndex;
  final Map<String, List<String>> selectedAnswers;
  // The full exam time in minutes, used to know how long the user took
  final int examTime;
  final int remainingSeconds;
  final bool isTimeOut;

  const ExamState({
    this.questionsState = const BaseState(),
    this.checkResultState = const BaseState(),
    this.currentIndex = 0,
    this.selectedAnswers = const {},
    this.examTime = 0,
    this.remainingSeconds = 0,
    this.isTimeOut = false,
  });

  ExamState copyWith({
    BaseState<List<QuestionEntity>>? questionsState,
    BaseState<CheckResultEntity>? checkResultState,
    int? currentIndex,
    Map<String, List<String>>? selectedAnswers,
    int? examTime,
    int? remainingSeconds,
    bool? isTimeOut,
  }) {
    return ExamState(
      questionsState: questionsState ?? this.questionsState,
      checkResultState: checkResultState ?? this.checkResultState,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      examTime: examTime ?? this.examTime,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isTimeOut: isTimeOut ?? this.isTimeOut,
    );
  }

  // The question shown now, or null before the questions load
  QuestionEntity? get currentQuestion {
    final List<QuestionEntity> questions = questionsState.data ?? [];
    if (currentIndex >= questions.length) return null;
    return questions[currentIndex];
  }

  int get questionsCount => questionsState.data?.length ?? 0;

  bool get isLastQuestion => currentIndex == questionsCount - 1;

  // True when the user chose at least one answer for the current question
  bool get isCurrentQuestionAnswered {
    final question = currentQuestion;
    if (question == null) return false;
    return selectedAnswers[question.id]?.isNotEmpty ?? false;
  }

  // The time the user took, in minutes, rounded up
  int get takenMinutes => ((examTime * 60 - remainingSeconds) / 60).ceil();

  @override
  List<Object?> get props => [
    questionsState,
    checkResultState,
    currentIndex,
    selectedAnswers,
    examTime,
    remainingSeconds,
    isTimeOut,
  ];
}
