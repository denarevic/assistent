import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en')) {
    _load();
  }

  void _load() async {
    final p = await SharedPreferences.getInstance();
    final lang = p.getString("lang") ?? "en";
    state = Locale(lang);
  }

  void switchLocale(String code) async {
    final p = await SharedPreferences.getInstance();
    await p.setString("lang", code);
    state = Locale(code);
  }
}

final localeProvider =
    StateNotifierProvider<LocaleNotifier, Locale>((_) => LocaleNotifier());
