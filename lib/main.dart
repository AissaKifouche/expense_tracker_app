import 'package:development/app_screens/home_page.dart';
import 'package:development/main_shell.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainShell(),
      title: "Expense Tracker",
    );
  }
}

