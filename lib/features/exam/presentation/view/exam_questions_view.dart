import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/core/widgets/empty_view.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_view_model.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/answer_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamView extends StatelessWidget {
  final ExamEntity exam;
    final String subjectName;

  const ExamView({super.key, required this.exam, required this.subjectName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      // Load the questions, the timer starts after they arrive
      create: (context) => getIt<ExamViewModel>()
        ..onEvent(GetQuestionsEvent(examId: exam.id, examTime: exam.duration)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.exam),
          actions: [
            // Only the timer rebuilds every second
            BlocBuilder<ExamViewModel, ExamState>(
              buildWhen: (previous, current) =>
                  previous.questionsState != current.questionsState ||
                  previous.remainingSeconds != current.remainingSeconds,
              builder: (context, state) {
                // Hide the timer until the questions arrive and it starts
                if (state.questionsState.data == null) {
                  return const SizedBox.shrink();
                }

                final int minutes = state.remainingSeconds ~/ 60;
                final int seconds = state.remainingSeconds % 60;

                // Red after half of the exam time
                final Color color =
                    state.remainingSeconds <= (exam.duration * 60) ~/ 2
                    ? AppColors.error
                    : AppColors.success;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Icon(Icons.alarm, color: color, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '${minutes.toString().padLeft(2, '0')}:'
                        '${seconds.toString().padLeft(2, '0')}',
                        style: TextStyle(color: color, fontSize: 16),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
         // Listens to more than one state change without nesting listeners
        body: MultiBlocListener(
          listeners: [
            // Show the time out dialog once, when the time is over
            BlocListener<ExamViewModel, ExamState>(
              listenWhen: (previous, current) =>
                  !previous.isTimeOut && current.isTimeOut,
              listener: (context, state) {
                showDialog(
                  context: context,
                  // Do not close when the user taps outside the dialog
                  barrierDismissible: false,
                  builder: (dialogContext) => PopScope(
                    // Do not close with the back button, only with View score
                    canPop: false,
                    child: AlertDialog(
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.hourglass_bottom,
                            size: 48,
                            color: AppColors.grey,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppStrings.timeOut,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: AppColors.error),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              // go back to exam view to be able to navigate to score screen
                              Navigator.pop(dialogContext);
                              // The submit listener opens the score screen
                              context.read<ExamViewModel>().onEvent(
                                SubmitExamEvent(
                                  exam: exam,
                                  subjectName: subjectName,
                                ),
                              );
                            },
                            child: const Text(AppStrings.viewScore),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            // Show the error or open the score screen after submit
            BlocListener<ExamViewModel, ExamState>(
              listenWhen: (previous, current) =>
                  previous.checkResultState != current.checkResultState,
              listener: (context, state) {
                final checkResultState = state.checkResultState;

                if (checkResultState.errMsg != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(checkResultState.errMsg!)),
                  );
                  return;
                }

                if (checkResultState.data != null) {
                  // Replace the exam screen so back does not return to it
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.score,
                    arguments: (
                      subjectName: subjectName,
                      exam: exam,
                      questions: state.questionsState.data!,
                      result: checkResultState.data!,
                    ),
                  );
                }
              },
            ),
          ],
          child: SafeArea(
            child: BlocBuilder<ExamViewModel, ExamState>(
              // Only decides between error, loading, empty and the questions
              buildWhen: (previous, current) =>
                  previous.questionsState != current.questionsState,
              builder: (context, state) {
                final questionsState = state.questionsState;

                if (questionsState.errMsg != null) {
                  return ErrorView(
                    message: questionsState.errMsg!,
                    onRetry: () => context.read<ExamViewModel>().onEvent(
                      GetQuestionsEvent(
                        examId: exam.id,
                        examTime: exam.duration,
                      ),
                    ),
                  );
                }

                // Still loading, or the request did not start yet
                if (questionsState.isLoading || questionsState.data == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                // The request finished but there are no questions
                if (questionsState.data!.isEmpty) {
                  return const EmptyView();
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Question number, progress bar and question text
                      BlocBuilder<ExamViewModel, ExamState>(
                        buildWhen: (previous, current) =>
                            previous.currentIndex != current.currentIndex,
                        builder: (context, state) {
                          // Safe, the list is not empty at this point
                          final question = state.currentQuestion!;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                '${AppStrings.question} ${state.currentIndex + 1} '
                                '${AppStrings.of} ${state.questionsCount}',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              LinearProgressIndicator(
                                value:
                                    (state.currentIndex + 1) /
                                    state.questionsCount,
                              ),
                              const SizedBox(height: 24),
                              Text(
                                question.question,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 16),

                      // Answers of the current question
                      Expanded(
                        child: BlocBuilder<ExamViewModel, ExamState>(
                          buildWhen: (previous, current) =>
                              previous.currentIndex != current.currentIndex ||
                              previous.selectedAnswers !=
                                  current.selectedAnswers,
                          builder: (context, state) {
                            // Safe, the list is not empty at this point
                            final question = state.currentQuestion!;
                            final List<String> selectedKeys =
                                state.selectedAnswers[question.id] ?? [];

                            return ListView.separated(
                              itemCount: question.answers.length,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final answer = question.answers[index];

                                return AnswerOptionTile(
                                  text: answer.text,
                                  isSelected: selectedKeys.contains(answer.key),
                                  isMultipleChoice:
                                      question.type.isMultipleChoice,
                                  onTap: () => context
                                      .read<ExamViewModel>()
                                      .onEvent(SelectAnswerEvent(answer.key)),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Back and Next, Next becomes Submit on the last question
                      BlocBuilder<ExamViewModel, ExamState>(
                        buildWhen: (previous, current) =>
                            previous.currentIndex != current.currentIndex ||
                            previous.selectedAnswers !=
                                current.selectedAnswers ||
                            previous.checkResultState !=
                                current.checkResultState,
                        builder: (context, state) {
                          final bool isSubmitting =
                              state.checkResultState.isLoading;

                          return Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed:
                                      state.currentIndex == 0 || isSubmitting
                                      ? null
                                      : () => context
                                            .read<ExamViewModel>()
                                            .onEvent(PreviousQuestionEvent()),
                                  child: const Text(AppStrings.back),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ElevatedButton(
                                  // Disabled until an answer is chosen, and while submitting
                                  onPressed:
                                      state.isCurrentQuestionAnswered &&
                                          !isSubmitting
                                      ? () => context
                                            .read<ExamViewModel>()
                                            .onEvent(
                                              state.isLastQuestion
                                                ? SubmitExamEvent(
                                                    exam: exam,
                                                    subjectName: subjectName,
                                                  )
                                                : NextQuestionEvent(),
                                            )
                                      : null,
                                  child: isSubmitting
                                      ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text(
                                          state.isLastQuestion
                                              ? AppStrings.submit
                                              : AppStrings.next,
                                        ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
