import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/widgets/empty_view.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/core/widgets/exam_card.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:exam_app_elevate/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubjectExamsView extends StatelessWidget {
  final String subjectId;

  const SubjectExamsView({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      // Load the subject as soon as the screen opens
      create: (context) => getIt<ExamViewModel>()
        ..onEvent(GetSubjectsByIdEvent(subjectId))
        ..onEvent(GetExamsOnSubjectEvent(subjectId)),
      child: Scaffold(
        appBar: AppBar(
          // Only the title rebuilds when the subject loads
          title: BlocBuilder<ExamViewModel, ExamState>(
            buildWhen: (previous, current) =>
                previous.subjectByIdState != current.subjectByIdState,
            builder: (context, state) {
              return Text(state.subjectByIdState.data?.name ?? '');
            },
          ),
        ),
        body: SafeArea(
          // Only the list rebuilds when the exams state changes
          child: BlocBuilder<ExamViewModel, ExamState>(
            buildWhen: (previous, current) =>
                previous.examsOnSubjectState != current.examsOnSubjectState,
            builder: (context, state) {
              final examsState = state.examsOnSubjectState;

              if (examsState.errMsg != null) {
                return ErrorView(
                  message: examsState.errMsg!,
                  onRetry: () => context.read<ExamViewModel>().onEvent(
                    GetExamsOnSubjectEvent(subjectId),
                  ),
                );
              }

              // Still loading, or the request did not start yet
              if (examsState.isLoading || examsState.data == null) {
                return const Center(child: CircularProgressIndicator());
              }

              final exams = examsState.data!;

              if (exams.isEmpty) {
                return const EmptyView();
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: exams.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final exam = exams[index];

                  return ExamCard(
                    type: ExamCardType.selection,
                    image: Assets.examImg.path,
                    level: exam.title,
                    questionCount: exam.numberOfQuestions,
                    duration: exam.duration,
                    onTap: () {
                      // TODO: go to start exam
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
