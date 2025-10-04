import 'package:flutter/material.dart';
import 'package:todo_app_for_keys/screens/keys/Todos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Todo App')),
        body: Todos(),
      ),
    );
  }
}
