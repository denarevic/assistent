import 'package:flutter/material.dart';
import '../../domain/models/task_model.dart';
import 'package:flutter/cupertino.dart';

class TaskListWidget extends StatelessWidget {
  final List<TaskModel> tasks;
  final Function(String) onToggle;
  const TaskListWidget({super.key, required this.tasks, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) return Center(child: Text('Задач нет'));
    return ListView.separated(
      itemCount: tasks.length,
      separatorBuilder: (_,__)=>Divider(),
      itemBuilder: (ctx,i){
        final t = tasks[i];
        return ListTile(
          leading: CircleAvatar(backgroundColor: t.completed?Colors.blue:Colors.orange, child: Icon(t.completed?Icons.check:Icons.circle)),
          title: Text(t.title),
          subtitle: Text(t.priority),
          trailing: IconButton(icon: Icon(Icons.chevron_right), onPressed: ()=>onToggle(t.id)),
        );
      }
    );
  }
}