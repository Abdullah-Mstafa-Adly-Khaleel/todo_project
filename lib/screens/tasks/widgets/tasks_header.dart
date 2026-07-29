import 'package:flutter/material.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/app_strings.dart';

class TasksHeader extends StatelessWidget {
  final int totalCount;
  final int completedCount;

  const TasksHeader({
    super.key,
    required this.totalCount,
    required this.completedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${AppStrings.tasksCount} ($totalCount)',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        Text(
          '$completedCount ${AppStrings.completed}',
          style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
        ),
      ],
    );
  }
}
