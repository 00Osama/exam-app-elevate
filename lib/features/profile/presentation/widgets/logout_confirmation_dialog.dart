import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      icon: const Icon(Icons.logout_rounded, size: 32),
      title: const Text(
        AppStrings.logoutConfirmationTitle,
        textAlign: TextAlign.center,
      ),
      content: const Text(
        AppStrings.logoutConfirmationMessage,
        textAlign: TextAlign.center,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 100,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 190, 115, 1),
                ),
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text(AppStrings.logoutConfirm),
              ),
            ),
            SizedBox(
              width: 100,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(AppStrings.cancel),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
