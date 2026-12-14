import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const StudyNoteApp());
}

class StudyNoteApp extends StatelessWidget {
  const StudyNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyNote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F3FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7050D2),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}