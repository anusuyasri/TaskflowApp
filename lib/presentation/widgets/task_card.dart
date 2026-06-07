import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/task/task_bloc.dart';
import '../../../domain/entities/task_entity.dart';
import '../../../core/theme/app_theme.dart';
import '../screens/tasks/add_task_screen.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final isComplete = task.status == TaskStatus.complete;

    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppTheme.error,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_outline_rounded,
            color: Colors.white, size: 24),
      ),
      onDismissed: (_) =>
          context.read<TaskBloc>().add(TaskDeleted(taskId: task.id)),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddTaskScreen(existingTask: task),
          ),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => context.read<TaskBloc>().add(TaskToggled(
                      taskId: task.id,
                      status: isComplete
                          ? TaskStatus.incomplete
                          : TaskStatus.complete,
                    )),
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isComplete
                          ? AppTheme.primary
                          : AppTheme.textGrey.withOpacity(0.4),
                      width: 2,
                    ),
                    color: isComplete ? AppTheme.primary : Colors.transparent,
                  ),
                  child: isComplete
                      ? const Icon(Icons.check, color: Colors.white, size: 13)
                      : null,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isComplete
                            ? AppTheme.textGrey
                            : AppTheme.textDark,
                        decoration: isComplete
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('d MMM').format(task.dueDate),
                      style: const TextStyle(
                          fontSize: 11, color: AppTheme.textGrey),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _PriorityTag(priority: task.priority),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriorityTag extends StatelessWidget {
  final TaskPriority priority;

  const _PriorityTag({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color bg;
    String label;
    switch (priority) {
      case TaskPriority.high:
        bg = AppTheme.priorityHigh;
        label = 'High';
        break;
      case TaskPriority.medium:
        bg = AppTheme.priorityMedium;
        label = 'Med';
        break;
      case TaskPriority.low:
        bg = AppTheme.priorityLow;
        label = 'Low';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
