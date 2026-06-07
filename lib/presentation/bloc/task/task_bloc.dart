import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/task_entity.dart';
import '../../../domain/repositories/task_repository.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository _taskRepository;
  StreamSubscription<List<TaskEntity>>? _taskSubscription;

  TaskBloc({required TaskRepository taskRepository})
      : _taskRepository = taskRepository,
        super(const TaskInitial()) {
    on<TasksLoaded>(_onTasksLoaded);
    on<TasksUpdatedFromStream>(_onTasksUpdated);
    on<TaskAdded>(_onTaskAdded);
    on<TaskUpdated>(_onTaskUpdated);
    on<TaskDeleted>(_onTaskDeleted);
    on<TaskToggled>(_onTaskToggled);
    on<TaskFilterChanged>(_onFilterChanged);
  }

  void _onTasksLoaded(TasksLoaded event, Emitter<TaskState> emit) {
    emit(const TaskLoading());
    _taskSubscription?.cancel();
    _taskSubscription =
        _taskRepository.getTasks(event.userId).listen((tasks) {
      add(TasksUpdatedFromStream(tasks: tasks));
    }, onError: (e) {
      emit(TaskError(message: e.toString()));
    });
  }

  void _onTasksUpdated(TasksUpdatedFromStream event, Emitter<TaskState> emit) {
    final currentState = state;
    TaskPriority? priority;
    TaskStatus? status;
    if (currentState is TaskLoaded) {
      priority = currentState.filterPriority;
      status = currentState.filterStatus;
    }
    emit(TaskLoaded(
      allTasks: event.tasks,
      filteredTasks: _applyFilter(event.tasks, priority, status),
      filterPriority: priority,
      filterStatus: status,
    ));
  }

  Future<void> _onTaskAdded(TaskAdded event, Emitter<TaskState> emit) async {
    try {
      await _taskRepository.addTask(event.task);
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  Future<void> _onTaskUpdated(
      TaskUpdated event, Emitter<TaskState> emit) async {
    try {
      await _taskRepository.updateTask(event.task);
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  Future<void> _onTaskDeleted(
      TaskDeleted event, Emitter<TaskState> emit) async {
    try {
      await _taskRepository.deleteTask(event.taskId);
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  Future<void> _onTaskToggled(
      TaskToggled event, Emitter<TaskState> emit) async {
    try {
      await _taskRepository.toggleTaskStatus(event.taskId, event.status);
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  void _onFilterChanged(TaskFilterChanged event, Emitter<TaskState> emit) {
    if (state is TaskLoaded) {
      final current = state as TaskLoaded;
      final newPriority =
          event.priority == current.filterPriority ? null : event.priority;
      final newStatus =
          event.status == current.filterStatus ? null : event.status;
      emit(TaskLoaded(
        allTasks: current.allTasks,
        filteredTasks: _applyFilter(current.allTasks, newPriority, newStatus),
        filterPriority: newPriority,
        filterStatus: newStatus,
      ));
    }
  }

  List<TaskEntity> _applyFilter(
    List<TaskEntity> tasks,
    TaskPriority? priority,
    TaskStatus? status,
  ) {
    return tasks.where((task) {
      final matchesPriority = priority == null || task.priority == priority;
      final matchesStatus = status == null || task.status == status;
      return matchesPriority && matchesStatus;
    }).toList();
  }

  @override
  Future<void> close() {
    _taskSubscription?.cancel();
    return super.close();
  }
}
