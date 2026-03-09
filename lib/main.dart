import 'package:flutter/material.dart';
import 'screens/chart_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Project 9',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const ChartScreen(),
    );
  }
}