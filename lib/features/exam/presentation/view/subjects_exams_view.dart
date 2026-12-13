import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/widgets/empty_view.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_view_model.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/exam_card.dart';
import 'package:exam_app_elevate/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubjectExamsView extends StatelessWidget {
  final SubjectEntity subject;

  const SubjectExamsView({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExploreViewModel>(
      // Load the exams of this subject as soon as the screen opens
      create: (context) =>
          getIt<ExploreViewModel>()
            ..onEvent(GetExamsOnSubjectEvent(subject.id)),
      child: Scaffold(
        // The title comes from the entity, no API call needed
        appBar: AppBar(title: Text(subject.name)),
        body: SafeArea(
          // Only the list rebuilds when the exams state changes
          child: BlocBuilder<ExploreViewModel, ExploreState>(
            buildWhen: (previous, current) =>
                previous.examsOnSubjectState != current.examsOnSubjectState,
            builder: (context, state) {
              final examsState = state.examsOnSubjectState;

              if (examsState.errMsg != null) {
                return ErrorView(
                  message: examsState.errMsg!,
                  onRetry: () => context.read<ExploreViewModel>().onEvent(
                    GetExamsOnSubjectEvent(subject.id),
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
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.startExam,
                      // The exam data does not have the subject name, so we send it with the exam as record 
                      arguments: (subjectName: subject.name, exam: exam),
                    ),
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
