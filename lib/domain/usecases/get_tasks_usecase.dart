import '../repositories/task_repository.dart';
import '../models/task_model.dart';

class GetTasksUseCase {
  final TaskRepository repo;
  GetTasksUseCase(this.repo);

  Future<List<TaskModel>> call() => repo.getAll();
}