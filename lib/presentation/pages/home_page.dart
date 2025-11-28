import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/task_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/task_list_widget.dart';
import '../widgets/charts_widget.dart';
import '../../core/constants.dart';
import '../../data/local/isar_service.dart';
import '../../data/repository/task_repository_impl.dart';
import '../../data/remote/api_service.dart';
import 'add_task_page.dart';
import 'analytics_page.dart';
import 'settings_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});
  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    // Initialize repository override
    _setupProviders();
  }

  Future<void> _setupProviders() async {
    final prefs = await SharedPreferences.getInstance();
    final local = LocalService(prefs);
    final repo = TaskRepositoryImpl(local: local, api: ApiService());
    // override provider at runtime
    ref.container.read(taskRepositoryProvider); // no-op to avoid analyzer
    ref.container.updateOverrides([
      taskRepositoryProvider.overrideWithValue(repo),
    ]);
    await ref.read(tasksNotifierProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(tasksNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Дашборд')),
      drawer: Drawer(
        child: ListView(padding: EdgeInsets.zero, children: [
          DrawerHeader(child: Text('Меню')),
          ListTile(title: Text('Аналитика'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AnalyticsPage()))),
          ListTile(title: Text('Настройки'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()))),
          ListTile(title: Text('Выйти'), onTap: () async { await ref.read(authControllerProvider).signOut(); ref.read(authStateProvider.notifier).state=false; }),
        ]),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTaskPage())), child: Icon(Icons.add)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Дашборд', style: Theme.of(context).textTheme.headline1),
            SizedBox(height: 12),
            Card(child: Padding(padding: EdgeInsets.all(12), child: ChartsWidget())),
            SizedBox(height: 12),
            Text('Задачи', style: Theme.of(context).textTheme.headline6),
            SizedBox(height: 8),
            Expanded(
              child: tasksAsync.when(
                data: (tasks) => TaskListWidget(tasks: tasks, onToggle: (id) => ref.read(tasksNotifierProvider.notifier).toggleComplete(id)),
                loading: () => Center(child: CircularProgressIndicator()),
                error: (_,__) => Center(child: Text('Ошибка')),
              ),
            )
          ],
        ),
      ),
    );
  }
}