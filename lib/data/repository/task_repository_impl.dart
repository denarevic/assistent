import '../../domain/models/task_model.dart';
import '../../domain/repositories/task_repository.dart';
import '../local/isar_service.dart';
import '../remote/api_service.dart';

class TaskRepositoryImpl implements TaskRepository {
  final LocalService local;
  final ApiService api;
  List<TaskModel> _cache = [];

  TaskRepositoryImpl({required this.local, required this.api});

  Future<void> _initCache() async {
    if (_cache.isEmpty) {
      _cache = await local.loadTasks();
      if (_cache.isEmpty) {
        _cache = _mockTasks();
        await local.saveTasks(_cache);
      }
    }
  }

  @override
  Future<List<TaskModel>> getAll() async {
    await _initCache();
    return List.unmodifiable(_cache);
  }

  @override
  Future<void> add(TaskModel t) async {
    _cache.insert(0, t);
    await local.saveTasks(_cache);
  }

  @override
  Future<void> update(TaskModel t) async {
    final idx = _cache.indexWhere((e) => e.id == t.id);
    if (idx != -1) _cache[idx] = t;
    await local.saveTasks(_cache);
  }

  @override
  Future<void> delete(String id) async {
    _cache.removeWhere((e) => e.id == id);
    await local.saveTasks(_cache);
  }

  @override
  Future<void> sync() async {
    // simple sync: send all tasks to api
    await api.syncTasks(_cache.map((e) => e.toMap()).toList());
  }

  List<TaskModel> _mockTasks() {
    final now = DateTime.now();
    return [
      TaskModel(title: 'Изучить экономику', priority: 'Высокий', dueDate: now.add(Duration(days: 2)), completed: false),
      TaskModel(title: 'Написать эссе', priority: 'Средний', dueDate: now.add(Duration(days: 5)), completed: false),
      TaskModel(title: 'Прочитать главу', priority: 'Низкий', dueDate: now.add(Duration(days: 1)), completed: true),
    ];
  }
}