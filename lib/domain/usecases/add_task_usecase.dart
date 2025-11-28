import '../repositories/task_repository.dart';
import '../models/task_model.dart';

class AddTaskUseCase {
  final TaskRepository repo;
  AddTaskUseCase(this.repo);

  Future<void> call(TaskModel t) => repo.add(t);
}