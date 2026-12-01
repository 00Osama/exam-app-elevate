import 'package:exam_app_elevate/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SubjectCard extends StatelessWidget {
  final String name;
  final String iconUrl;
  final VoidCallback? onTap;

  const SubjectCard({
    super.key,
    required this.name,
    required this.iconUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: AppColors.shadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Image.network(
                iconUrl,
                width: 40,
                height: 40,
                fit: BoxFit.contain,
                // Show a simple icon if the image fails to load
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.menu_book, size: 40, color: AppColors.grey),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  name,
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