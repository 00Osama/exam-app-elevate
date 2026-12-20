import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/widgets/empty_view.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/result_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/results_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/results_view_model.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/exam_card.dart';
import 'package:exam_app_elevate/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SavedResultsView extends StatelessWidget {
  // True when the results tab is the one shown now
  final bool isSelected;

  const SavedResultsView({super.key, required this.isSelected});
  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    // Build nothing while hidden. When the tab is opened again,
    // a new BlocProvider is created and loads the results again
    if (!isSelected) return const SizedBox.shrink();
    return  BlocProvider<ResultsViewModel>(
       create: (context) =>
          getIt<ResultsViewModel>()..onEvent(GetSavedResultsEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.results)),
        body: SafeArea(
          child: BlocBuilder<ResultsViewModel, ResultsState>(
            builder: (context, state) {
              final resultsState = state.resultsState;
      
              if (resultsState.errMsg != null) {
                return ErrorView(
                  message: resultsState.errMsg!,
                  onRetry: () => context.read<ResultsViewModel>().onEvent(
                    GetSavedResultsEvent(),
                  ),
                );
              }
      
              // Still loading, or the request did not start yet
              if (resultsState.isLoading || resultsState.data == null) {
                return const Center(child: CircularProgressIndicator());
              }
      
              // No exam is finished yet
              if (resultsState.data!.isEmpty) {
                return const EmptyView();
              }
      
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Every subject name, then its exams under it
                  for (final subject in state.resultsBySubject.entries) ...[
                  // For each subject: its name, then the cards of its exams
                  // ... (spread) adds these widgets one by one to the list,
                  // instead of adding them as a list inside the list
                    Text(subject.key, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 12),
                    for (final savedResult in subject.value)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ExamCard(
                          type: ExamCardType.result,
                          image: Assets.examImg.path,
                          level: savedResult.examTitle,
                          questionCount: savedResult.numberOfQuestions,
                          duration: savedResult.duration,
                          correctAnswers: savedResult.result.correct,
                          timeTaken: savedResult.takenMinutes,
                          // Open the same results screen used after the score
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.results,
                            arguments: (
                              questions: savedResult.questions,
                              result: savedResult.result,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 12),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}