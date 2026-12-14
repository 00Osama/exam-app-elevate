import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/core/widgets/empty_view.dart';
import 'package:exam_app_elevate/core/widgets/error_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/explore_view_model.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExploreViewModel>(
      // Load the subjects as soon as the screen opens
      create: (context) =>
          getIt<ExploreViewModel>()..onEvent(GetAllSubjectsEvent()),
      child: Builder(
        builder: (context) => Scaffold(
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

                  // Search
                  TextField(
                    onChanged: (value) => context
                        .read<ExploreViewModel>()
                        .onEvent(SearchSubjectsEvent(value)),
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

                  // Only the list rebuilds when the subjects or search change
                  Expanded(
                    child: BlocBuilder<ExploreViewModel, ExploreState>(
                      buildWhen: (previous, current) =>
                          previous.subjectsState != current.subjectsState ||
                          previous.searchQuery != current.searchQuery,
                      builder: (context, state) {
                        final subjectsState = state.subjectsState;

                        if (subjectsState.errMsg != null) {
                          return ErrorView(
                            message: subjectsState.errMsg!,
                            onRetry: () => context
                                .read<ExploreViewModel>()
                                .onEvent(GetAllSubjectsEvent()),
                          );
                        }

                        // Still loading, or the request did not start yet
                        if (subjectsState.isLoading ||
                            subjectsState.data == null) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final subjects = state.filteredSubjects;

                        if (subjects.isEmpty) {
                          return EmptyView(
                            message: state.searchQuery.isEmpty
                                ? AppStrings.noDataFound
                                : AppStrings.noSearchResults,
                          );
                        }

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
                                arguments: subject,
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
      ),
    );
  }
}
