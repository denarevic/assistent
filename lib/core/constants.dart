import 'package:flutter/material.dart';

const kAppTitle = 'Умный персональный ассистент';

const primaryBlue = Color(0xFF2F80ED);
const accentBlue = Color(0xFF56CCF2);
const bgColor = Color(0xFFFFFFFF);

final lightTheme = ThemeData(
  primaryColor: primaryBlue,
  scaffoldBackgroundColor: bgColor,
  appBarTheme: AppBarTheme(backgroundColor: bgColor, elevation: 0, foregroundColor: Colors.black),
  floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: primaryBlue),
  textTheme: TextTheme(
    headline1: TextStyle(fontSize: 34, fontFamily: 'Roboto', fontWeight: FontWeight.w700),
    headline6: TextStyle(fontSize: 20),
    bodyText1: TextStyle(fontSize: 16),
  ),
);

final darkTheme = ThemeData.dark();