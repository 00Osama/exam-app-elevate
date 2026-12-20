import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/answer_result_status.dart';
import 'package:flutter/material.dart';

// An answer shown in the answers screen, colored by its status
class AnswerResultTile extends StatelessWidget {
  final String text;
  final bool isMultipleChoice;
  final AnswerResultStatus status;

  const AnswerResultTile({
    super.key,
    required this.text,
    required this.isMultipleChoice,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    // Green for the correct answer, red for the wrong one, blue for the rest
    final Color color = switch (status) {
      // A switch returns a value for each status
      AnswerResultStatus.correct => AppColors.success,
      AnswerResultStatus.wrong => AppColors.error,
      AnswerResultStatus.none => AppColors.primary,
    };

    final Color backgroundColor = switch (status) {
      AnswerResultStatus.correct => AppColors.successBackground,
      AnswerResultStatus.wrong => AppColors.errorBackground,
      AnswerResultStatus.none => AppColors.optionBackground,
    };

    // Filled icon for the correct and the wrong answers, empty for the rest
    final IconData icon = switch (status) {
      AnswerResultStatus.none =>
        isMultipleChoice
            ? Icons.check_box_outline_blank
            : Icons.radio_button_unchecked,
      _ => isMultipleChoice ? Icons.check_box : Icons.radio_button_checked,
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        // Only the correct and the wrong answers have a border
        border: status == AnswerResultStatus.none
            ? null
            : Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}