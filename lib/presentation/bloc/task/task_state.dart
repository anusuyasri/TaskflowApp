part of 'task_bloc.dart';

abstract class TaskState extends Equatable {
  const TaskState();
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskLoaded extends TaskState {
  final List<TaskEntity> allTasks;
  final List<TaskEntity> filteredTasks;
  final TaskPriority? filterPriority;
  final TaskStatus? filterStatus;

  const TaskLoaded({
    required this.allTasks,
    required this.filteredTasks,
    this.filterPriority,
    this.filterStatus,
  });

  @override
  List<Object?> get props =>
      [allTasks, filteredTasks, filterPriority, filterStatus];
}

class TaskError extends TaskState {
  final String message;
  const TaskError({required this.message});
  @override
  List<Object?> get props => [message];
}
