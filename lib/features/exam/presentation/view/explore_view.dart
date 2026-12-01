import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      // Load the subjects as soon as the screen opens
      create: (context) =>
          getIt<ExamViewModel>()..onEvent(GetAllSubjectsEvent()),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.survey,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: AppColors.primary),
                ),
                const SizedBox(height: 16),

                // Search , no logic
                TextField(
                  decoration: InputDecoration(
                    hintText: AppStrings.search,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(color: AppColors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                Text(
                  AppStrings.browseBySubject,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),

                // Only the list rebuilds when the subjects state changes
                Expanded(
                  child: BlocBuilder<ExamViewModel, ExamState>(
                    buildWhen: (previous, current) =>
                        previous.subjectsState != current.subjectsState,
                    builder: (context, state) {
                      final subjectsState = state.subjectsState;

                      if (subjectsState.errMsg != null) {
                        return ErrorView(
                          message: subjectsState.errMsg!,
                          onRetry: () => context.read<ExamViewModel>().onEvent(
                            GetAllSubjectsEvent(),
                          ),
                        );
                      }

                      // Still loading, or the request did not start yet
                      if (subjectsState.isLoading ||
                          subjectsState.data == null) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final subjects = subjectsState.data!;

                      return ListView.separated(
                        itemCount: subjects.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final subject = subjects[index];

                          return SubjectCard(
                            name: subject.name,
                            iconUrl: subject.icon,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.subjectExams,
                              arguments: subject.id,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
