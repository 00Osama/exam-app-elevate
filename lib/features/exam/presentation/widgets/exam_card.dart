import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ExamCardType { selection, result }

class ExamCard extends StatelessWidget {
  final ExamCardType type;
  final String image;

  // Choose exam level
  final String level;
  final int questionCount;
  final int duration;
  final double? fromMark;
  final double? toMark;

  // Exam result
  final int? correctAnswers;
  final int? timeTaken;

  final VoidCallback? onTap;

  const ExamCard({
    super.key,
    required this.type,
    required this.image,
    required this.level,
    required this.questionCount,
    required this.duration,
    this.fromMark,
    this.toMark,
    this.correctAnswers,
    this.timeTaken,
    this.onTap,
  });

  bool get isResult => type == ExamCardType.result;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      elevation: 3,
      shadowColor: AppColors.shadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SvgPicture.asset(
                image,
                width: 76,
                height: 76,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            level,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        Text(
                          '$duration ${AppStrings.minutes}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$questionCount ${AppStrings.question}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (isResult)
                      Text(
                        '$correctAnswers ${AppStrings.correctAnswersIn} '
                        '$timeTaken ${AppStrings.min}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    else
                      Text(
                        '${AppStrings.from}${fromMark?.toStringAsFixed(2)}   '
                        '${AppStrings.to}${toMark?.toStringAsFixed(2)}',
                        style: theme.textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
