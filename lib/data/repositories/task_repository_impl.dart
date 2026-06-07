import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final FirebaseFirestore _firestore;

  TaskRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference get _tasks => _firestore.collection('tasks');

  @override
  Stream<List<TaskEntity>> getTasks(String userId) {
    return _tasks
        .where('userId', isEqualTo: userId)
        .orderBy('dueDate', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<void> addTask(TaskEntity task) async {
    final model = TaskModel.fromEntity(task);
    await _tasks.doc(task.id).set(model.toFirestore());
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
    final model = TaskModel.fromEntity(task);
    await _tasks.doc(task.id).update(model.toFirestore());
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _tasks.doc(taskId).delete();
  }

  @override
  Future<void> toggleTaskStatus(String taskId, TaskStatus status) async {
    await _tasks.doc(taskId).update({'status': status.name});
  }
}
