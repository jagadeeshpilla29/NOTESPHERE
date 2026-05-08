import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum AppSnackBarTone { info, success, error }

Future<bool> showConfirmationDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  IconData icon = Icons.help_outline_rounded,
  bool isDestructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierColor: AppColors.overlay,
    builder: (dialogContext) {
      final theme = Theme.of(dialogContext);
      final accent = isDestructive ? AppColors.danger : AppColors.brand;
      final accentSoft = isDestructive
          ? AppColors.dangerSoft
          : AppColors.brandSoft;

      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: accentSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            Text(message, style: theme.textTheme.bodyLarge),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );

  return result ?? false;
}

void showAppSnackBar(
  BuildContext context,
  String message, {
  AppSnackBarTone tone = AppSnackBarTone.info,
  IconData? icon,
}) {
  final messenger = ScaffoldMessenger.of(context);
  final background = switch (tone) {
    AppSnackBarTone.info => AppColors.ink,
    AppSnackBarTone.success => AppColors.success,
    AppSnackBarTone.error => AppColors.danger,
  };
  final resolvedIcon = icon ??
      switch (tone) {
        AppSnackBarTone.info => Icons.info_outline_rounded,
        AppSnackBarTone.success => Icons.check_circle_outline_rounded,
        AppSnackBarTone.error => Icons.error_outline_rounded,
      };

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Row(
          children: [
            Icon(resolvedIcon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
}
