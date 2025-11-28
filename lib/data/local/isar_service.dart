// isar_service.dart
// This is a simplified Isar example. To use Isar, add isar, isar_flutter_libs and run build_runner for codegen.
// Here we provide a simple file-based fallback for demo if Isar isn't configured.
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/task_model.dart';

class LocalService {
  final SharedPreferences prefs;
  static const _key = 'tasks_json';

  LocalService(this.prefs);

  Future<List<TaskModel>> loadTasks() async {
    final s = prefs.getString(_key);
    if (s == null || s.isEmpty) return [];
    final List decoded = jsonDecode(s);
    return decoded.map((e) => TaskModel.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> saveTasks(List<TaskModel> tasks) async {
    final list = tasks.map((t) => t.toMap()).toList();
    await prefs.setString(_key, jsonEncode(list));
  }
}