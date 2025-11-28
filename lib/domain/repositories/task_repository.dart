import '../models/task_model.dart';

abstract class TaskRepository {
  Future<List<TaskModel>> getAll();
  Future<void> add(TaskModel t);
  Future<void> update(TaskModel t);
  Future<void> delete(String id);
  Future<void> sync();
}