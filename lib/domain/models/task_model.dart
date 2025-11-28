import 'package:uuid/uuid.dart';

class TaskModel {
  final String id;
  final String title;
  final String priority;
  final DateTime dueDate;
  final bool completed;

  TaskModel({String? id, required this.title, required this.priority, required this.dueDate, required this.completed})
      : id = id ?? Uuid().v4();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'priority': priority,
      'dueDate': dueDate.toIso8601String(),
      'completed': completed,
    };
  }

  static TaskModel fromMap(Map<String, dynamic> m) {
    return TaskModel(
      id: m['id'] as String?,
      title: m['title'] as String,
      priority: m['priority'] as String,
      dueDate: DateTime.parse(m['dueDate'] as String),
      completed: m['completed'] as bool,
    );
  }
}