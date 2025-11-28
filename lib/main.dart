// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants.dart';
import 'data/local/storage.dart';
import 'data/repository/transaction_repository_impl.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/providers/transaction_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorage(prefs);
  final repo = TransactionRepositoryImpl(storage: storage);

  runApp(
    ProviderScope(
      overrides: [
        transactionRepositoryProvider.overrideWithValue(repo),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: kAppTitle,
      theme: ThemeData(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: kBackgroundColor,
        appBarTheme: AppBarTheme(backgroundColor: kPrimaryColor),
        floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: kAccentColor),
      ),
      home: const HomePage(),
    );
  }
}