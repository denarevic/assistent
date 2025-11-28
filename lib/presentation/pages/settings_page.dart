import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            value: theme == ThemeMode.dark,
            title: const Text("Dark Theme"),
            onChanged: (_) => ref.read(themeProvider.notifier).toggle(),
          ),
          ListTile(
            title: const Text("Language"),
            subtitle: Text(locale.languageCode),
            trailing: DropdownButton<String>(
              value: locale.languageCode,
              onChanged: (v) =>
                  ref.read(localeProvider.notifier).switchLocale(v!),
              items: const [
                DropdownMenuItem(value: "en", child: Text("English")),
                DropdownMenuItem(value: "ru", child: Text("Русский")),
              ],
            ),
          )
        ],
      ),
    );
  }
}
