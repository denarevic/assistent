import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/task_model.dart';
import '../providers/task_provider.dart';

class AddTaskPage extends ConsumerStatefulWidget {
  const AddTaskPage({super.key});

  @override
  ConsumerState<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends ConsumerState<AddTaskPage> {
  final _title = TextEditingController();
  String _priority = 'Средний';
  DateTime _due = DateTime.now().add(Duration(days: 1));
  bool _reminder = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Добавить задачу')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _title, decoration: InputDecoration(hintText: 'Написать эссе')),
          SizedBox(height: 12),
          DropdownButtonFormField<String>(value: _priority, items: ['Высокий','Средний','Низкий'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v)=>setState(()=>_priority=v!)),
          SizedBox(height: 12),
          TextField(controller: TextEditingController(text: '${_due.day} ${_due.month} ${_due.year}'), decoration: InputDecoration(hintText: 'Срок'), readOnly: true),
          SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Напоминание'), Switch(value: _reminder, onChanged: (v)=>setState(()=>_reminder=v))]),
          SizedBox(height: 20),
          SizedBox(width: double.infinity, height: 52, child: ElevatedButton(onPressed: _add, child: Text('Добавить')))
        ]),
      ),
    );
  }

  Future<void> _add() async {
    final t = TaskModel(title: _title.text.trim(), priority: _priority, dueDate: _due, completed: false);
    await ref.read(tasksNotifierProvider.notifier).add(t);
    Navigator.of(context).pop();
  }
}