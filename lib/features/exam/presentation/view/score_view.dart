import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/score_count_row.dart';
import 'package:flutter/material.dart';

class ScoreView extends StatelessWidget {
  final String subjectName;
  final ExamEntity exam;
  final List<QuestionEntity> questions;
  final CheckResultEntity result;

  const ScoreView({
    super.key,
    required this.subjectName,
    required this.exam,
    required this.questions,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // The score circle is about a quarter of the screen width
    final double circleSize = MediaQuery.sizeOf(context).width * 0.27;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.examScore)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(AppStrings.yourScore, style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),

              Row(
                children: [
                  // Blue for the correct part, red for the rest
                  SizedBox(
                    width: circleSize,
                    height: circleSize,
                    child: Stack(
                      // The circle takes the full size of the SizedBox
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          // With a value it shows a percent instead of spinning,
                          // it takes a number from 0 to 1
                          value: result.percentage / 100,
                          strokeWidth: 6,
                          color: AppColors.primary,
                          backgroundColor: AppColors.error,
                        ),
                        Center(
                          child: Text(
                            '${result.percentage}%',
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      children: [
                        ScoreCountRow(
                          label: AppStrings.correct,
                          count: result.correct,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 12),
                        ScoreCountRow(
                          label: AppStrings.incorrect,
                          count: result.wrong,
                          color: AppColors.error,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 56),

              ElevatedButton(
                // Open the results screen with the questions and the result
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.results,
                  arguments: (questions: questions, result: result),
                ),
                child: const Text(AppStrings.showResults),
              ),
              const SizedBox(height: 16),

              OutlinedButton(
                // Start the same exam from the beginning
                onPressed: () => Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.exam,
                  arguments: (subjectName: subjectName, exam: exam),
                ),
                child: const Text(AppStrings.startAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
