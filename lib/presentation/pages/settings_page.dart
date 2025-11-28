import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Настройки')),
      body: ListView(children: [
        ListTile(title: Text('Тема'), trailing: Text('Светлая')),
        ListTile(title: Text('Язык'), trailing: Text('Русский')),
        SwitchListTile(value: true, onChanged: (v) {}, title: Text('Уведомления')),
        SwitchListTile(value: true, onChanged: (v) {}, title: Text('Синхронизация')),
        SizedBox(height: 24),
        Padding(padding: EdgeInsets.symmetric(horizontal:16), child: SizedBox(width: double.infinity, height:52, child: ElevatedButton(onPressed: () async { await ref.read(authControllerProvider).signOut(); ref.read(authStateProvider.notifier).state=false; }, child: Text('Выйти')))),
      ]),
    );
  }
}