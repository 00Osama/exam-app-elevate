import 'dart:async';

import 'package:exam_app_elevate/config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_all_questions_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamViewModel extends Cubit<ExamState> {
  final GetAllQuestionsUseCase _getAllQuestionsUseCase;

  // Counts down every second while the exam is running
  Timer? _timer;

  ExamViewModel(this._getAllQuestionsUseCase) : super(const ExamState());

  // The only entry point for the view
  void onEvent(ExamEvents event) {
    switch (event) {
      case GetQuestionsEvent():
      _getQuestions(event.examId, event.examTime);
      case SelectAnswerEvent():
        _selectAnswer(event.answerKey);
      case NextQuestionEvent():
            // Do not move before the current question is answered
        if (!state.isLastQuestion && state.isCurrentQuestionAnswered) {
          emit(state.copyWith(currentIndex: state.currentIndex + 1));
        }
      case PreviousQuestionEvent():
        if (state.currentIndex > 0) {
          emit(state.copyWith(currentIndex: state.currentIndex - 1));
        }
      case SubmitExamEvent():
        _submitExam();
    }
  }

  Future<void> _getQuestions(String examId, int examTime) async {
    emit(
      state.copyWith(
        questionsState: state.questionsState.copyWith(isLoading: true),
      ),
    );

    final BaseResponse<List<QuestionEntity>> apiResult =
        await _getAllQuestionsUseCase(examId);

    if (isClosed) return;

    switch (apiResult) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              isLoading: false,
              data: apiResult.data,
            ),
          ),
        );
        // Start the timer only after the questions arrive
        _startTimer(examTime);
      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              isLoading: false,
              errMsg: apiResult.errMessage,
            ),
          ),
        );
    }
  }

  void _selectAnswer(String answerKey) {
    final QuestionEntity? question = state.currentQuestion;
    if (question == null || state.isTimeOut) return;

    // Work on copies, so Equatable sees a new state
    final Map<String, List<String>> answers = Map.of(state.selectedAnswers);
    final List<String> keys = List.of(answers[question.id] ?? []);

    if (question.type.isMultipleChoice) {
      // Multiple choice: tap again to unselect (toggle)
      keys.contains(answerKey) ? keys.remove(answerKey) : keys.add(answerKey);
      answers[question.id] = keys;
    } else {
      // Single choice: the new answer replaces the old one
      answers[question.id] = [answerKey];
    }

    emit(state.copyWith(selectedAnswers: answers));
  }

  void _startTimer(int examTime) {
    _timer?.cancel();
    emit(state.copyWith(remainingSeconds: examTime * 60));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final int seconds = state.remainingSeconds - 1;

      if (seconds <= 0) {
        timer.cancel();
        emit(state.copyWith(remainingSeconds: 0, isTimeOut: true));
        return;
      }

      emit(state.copyWith(remainingSeconds: seconds));
    });
  }

  void _submitExam() {
    // Stop the timer first, so the time out does not show after submit
    _timer?.cancel();

    // TODO: send state.selectedAnswers to the check API
  }

  // Stop the timer when the screen is closed
  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
