import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// Shown when a list comes back empty
class EmptyView extends StatelessWidget {
  final String message;

  const EmptyView({super.key, this.message = AppStrings.noDataFound});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 64, color: AppColors.grey),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}