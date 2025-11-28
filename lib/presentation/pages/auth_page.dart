import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';

class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text('Аутентификация', style: Theme.of(context).textTheme.headline1),
            SizedBox(height: 20),
            TextField(controller: _email, decoration: InputDecoration(hintText: 'Электронная почта')),
            SizedBox(height: 12),
            TextField(controller: _pass, decoration: InputDecoration(hintText: 'Пароль'), obscureText: true),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(onPressed: _login, child: Text('Войти')),
            ),
            SizedBox(height: 12),
            GestureDetector(onTap: () {/* navigate to register - implement as needed */}, child: Text('Нет аккаунта? Зарегистрироваться', style: TextStyle(color: Colors.blue))),
          ],
        ),
      ),
    );
  }

  Future<void> _login() async {
    setState(() => _isLoading = true);
    try {
      await ref.read(authControllerProvider).signIn(_email.text.trim(), _pass.text.trim());
      ref.read(authStateProvider.notifier).state = true;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка входа')));
    } finally {
      setState(() => _isLoading = false);
    }
  }
}