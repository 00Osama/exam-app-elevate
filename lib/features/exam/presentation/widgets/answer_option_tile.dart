import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// One answer of a question, as a radio for single choice or a checkbox for multiple choice
class AnswerOptionTile extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isMultipleChoice;
  final VoidCallback onTap;

  const AnswerOptionTile({
    super.key,
    required this.text,
    required this.isSelected,
    required this.isMultipleChoice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Pick the icon based on the question type and if it is selected
    final IconData icon = isMultipleChoice
        ? (isSelected ? Icons.check_box : Icons.check_box_outline_blank)
        : (isSelected
            ? Icons.radio_button_checked
            : Icons.radio_button_unchecked);

    return Material(
      color: isSelected ? AppColors.selectedOption : AppColors.optionBackground,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}