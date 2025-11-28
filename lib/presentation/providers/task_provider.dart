import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/task_model.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/add_task_usecase.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  throw UnimplementedError();
});

final getTasksUseCaseProvider = Provider((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return GetTasksUseCase(repo);
});

final addTaskUseCaseProvider = Provider((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return AddTaskUseCase(repo);
});

class TasksNotifier extends AsyncNotifier<List<TaskModel>> {
  @override
  Future<List<TaskModel>> build() async {
    final get = ref.read(getTasksUseCaseProvider);
    return await get();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.read(getTasksUseCaseProvider)());
  }

  Future<void> add(TaskModel t) async {
    final add = ref.read(addTaskUseCaseProvider);
    await add.call(t);
    state = await AsyncValue.guard(() => ref.read(getTasksUseCaseProvider)());
  }

  Future<void> toggleComplete(String id) async {
    final list = await ref.read(getTasksUseCaseProvider)();
    final idx = list.indexWhere((e) => e.id == id);
    if (idx == -1) return;
    final updated = TaskModel(
      id: list[idx].id,
      title: list[idx].title,
      priority: list[idx].priority,
      dueDate: list[idx].dueDate,
      completed: !list[idx].completed,
    );
    await ref.read(taskRepositoryProvider).update(updated);
    state = await AsyncValue.guard(() => ref.read(getTasksUseCaseProvider)());
  }
}

final tasksNotifierProvider = AsyncNotifierProvider<TasksNotifier, List<TaskModel>>(() => TasksNotifier());