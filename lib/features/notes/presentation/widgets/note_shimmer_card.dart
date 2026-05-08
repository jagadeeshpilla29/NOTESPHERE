import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class NoteShimmerCard extends StatelessWidget {
  const NoteShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.cloud,
      highlightColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 18, width: 160, color: AppColors.surface),
            const SizedBox(height: AppSpacing.md),
            Container(height: 12, width: double.infinity, color: AppColors.surface),
            const SizedBox(height: AppSpacing.sm),
            Container(height: 12, width: 220, color: AppColors.surface),
            const SizedBox(height: AppSpacing.xl),
            Container(height: 10, width: 110, color: AppColors.surface),
          ],
        ),
      ),
    );
  }
}
