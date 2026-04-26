import 'package:flutter/material.dart';
import 'package:nti_task_2/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'NTI Task 2', home: HomeScreen());
  }
}
