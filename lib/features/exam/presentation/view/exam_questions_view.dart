import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_view_model.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/answer_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamView extends StatelessWidget {
  final ExamEntity exam;

  const ExamView({super.key, required this.exam});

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
                  previous.remainingSeconds != current.remainingSeconds,
              builder: (context, state) {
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
                        '${minutes.toString().padLeft(2, '0')}.'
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
        // Show the time out dialog once, when the time is over
        body: BlocListener<ExamViewModel, ExamState>(
          listenWhen: (previous, current) =>
              !previous.isTimeOut && current.isTimeOut,
          listener: (context, state) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (dialogContext) => AlertDialog(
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
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.error,
                          ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        context.read<ExamViewModel>().onEvent(SubmitExamEvent());
                        // TODO: go to the score screen
                      },
                      child: const Text(AppStrings.viewScore),
                    ),
                  ],
                ),
              ),
            );
          },
          child: SafeArea(
            child: BlocBuilder<ExamViewModel, ExamState>(
              // Do not rebuild the questions every second for the timer
              buildWhen: (previous, current) =>
                  previous.questionsState != current.questionsState ||
                  previous.currentIndex != current.currentIndex ||
                  previous.selectedAnswers != current.selectedAnswers,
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

                final question = state.currentQuestion;

                // Still loading, or the request did not start yet
                if (questionsState.isLoading || question == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                final List<String> selectedKeys =
                    state.selectedAnswers[question.id] ?? [];

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Question 3 of 10 and the progress bar
                      Text(
                        '${AppStrings.question} ${state.currentIndex + 1} '
                        '${AppStrings.of} ${state.questionsCount}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: (state.currentIndex + 1) / state.questionsCount,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        question.question,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),

                      // Answers of the current question
                      Expanded(
                        child: ListView.separated(
                          itemCount: question.answers.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final answer = question.answers[index];

                            return AnswerOptionTile(
                              text: answer.text,
                              isSelected: selectedKeys.contains(answer.key),
                              isMultipleChoice: question.isMultipleChoice,
                              onTap: () => context
                                  .read<ExamViewModel>()
                                  .onEvent(SelectAnswerEvent(answer.key)),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Back and Next, Next becomes Submit on the last question
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: state.currentIndex == 0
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
                              onPressed: () => context
                                  .read<ExamViewModel>()
                                  .onEvent(
                                    state.isLastQuestion
                                        ? SubmitExamEvent()
                                        : NextQuestionEvent(),
                                  ),
                              child: Text(
                                state.isLastQuestion
                                    ? AppStrings.submit
                                    : AppStrings.next,
                              ),
                            ),
                          ),
                        ],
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