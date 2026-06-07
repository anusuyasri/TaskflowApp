part of 'task_bloc.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();
  @override
  List<Object?> get props => [];
}

class TasksLoaded extends TaskEvent {
  final String userId;
  const TasksLoaded({required this.userId});
  @override
  List<Object?> get props => [userId];
}

class TaskAdded extends TaskEvent {
  final TaskEntity task;
  const TaskAdded({required this.task});
  @override
  List<Object?> get props => [task];
}

class TaskUpdated extends TaskEvent {
  final TaskEntity task;
  const TaskUpdated({required this.task});
  @override
  List<Object?> get props => [task];
}

class TaskDeleted extends TaskEvent {
  final String taskId;
  const TaskDeleted({required this.taskId});
  @override
  List<Object?> get props => [taskId];
}

class TaskToggled extends TaskEvent {
  final String taskId;
  final TaskStatus status;
  const TaskToggled({required this.taskId, required this.status});
  @override
  List<Object?> get props => [taskId, status];
}

class TaskFilterChanged extends TaskEvent {
  final TaskPriority? priority;
  final TaskStatus? status;
  const TaskFilterChanged({this.priority, this.status});
  @override
  List<Object?> get props => [priority, status];
}

class TasksUpdatedFromStream extends TaskEvent {
  final List<TaskEntity> tasks;
  const TasksUpdatedFromStream({required this.tasks});
  @override
  List<Object?> get props => [tasks];
}
