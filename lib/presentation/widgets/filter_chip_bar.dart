import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/task_entity.dart';

class FilterChipBar extends StatelessWidget {
  final TaskPriority? filterPriority;
  final TaskStatus? filterStatus;
  final ValueChanged<TaskPriority> onPriorityTap;
  final ValueChanged<TaskStatus> onStatusTap;

  const FilterChipBar({
    super.key,
    required this.filterPriority,
    required this.filterStatus,
    required this.onPriorityTap,
    required this.onStatusTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _chip(
            label: 'Completed',
            selected: filterStatus == TaskStatus.complete,
            color: AppTheme.priorityLow,
            onTap: () => onStatusTap(TaskStatus.complete),
          ),
          _chip(
            label: 'Incomplete',
            selected: filterStatus == TaskStatus.incomplete,
            color: AppTheme.textGrey,
            onTap: () => onStatusTap(TaskStatus.incomplete),
          ),
          _chip(
            label: 'High',
            selected: filterPriority == TaskPriority.high,
            color: AppTheme.priorityHigh,
            onTap: () => onPriorityTap(TaskPriority.high),
          ),
          _chip(
            label: 'Medium',
            selected: filterPriority == TaskPriority.medium,
            color: AppTheme.priorityMedium,
            onTap: () => onPriorityTap(TaskPriority.medium),
          ),
          _chip(
            label: 'Low',
            selected: filterPriority == TaskPriority.low,
            color: AppTheme.priorityLow,
            onTap: () => onPriorityTap(TaskPriority.low),
          ),
        ],
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8, top: 6, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? color : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.white : color,
            ),
          ),
        ),
      ),
    );
  }
}
