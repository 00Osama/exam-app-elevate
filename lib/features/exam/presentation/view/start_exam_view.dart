import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class StartExamView extends StatelessWidget {
  final String subjectName;
  final ExamEntity exam;

  const StartExamView({
    super.key,
    required this.subjectName,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Subject name and exam duration
            Row(
              children: [
                Image.asset(Assets.examImg.path, width: 40, height: 40),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(subjectName, style: theme.textTheme.titleLarge),
                ),
                Text(
                  '${exam.duration} ${AppStrings.minutes}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Exam title and number of questions
            Row(
              children: [
                Text(exam.title, style: theme.textTheme.bodyLarge),
                const SizedBox(width: 8),
                const SizedBox(
                  height: 16,
                  child: VerticalDivider(color: AppColors.grey, width: 1),
                ),
                const SizedBox(width: 8),
                Text(
                  '${exam.numberOfQuestions} ${AppStrings.question}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),

            // Instructions
            Text(AppStrings.instructions, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final String instruction in AppStrings.examInstructions)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '${AppStrings.bullet}  $instruction',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(
                context,
                AppRoutes.exam,
                arguments: (subjectName: subjectName, exam: exam),

              ),
              child: const Text(AppStrings.start),
            ),
          ],
        ),
      ),
    );
  }
}
