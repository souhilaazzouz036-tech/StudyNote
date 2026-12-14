import 'package:flutter/material.dart';

void main() {
  runApp(const StudyNoteApp());
}

class StudyNoteApp extends StatelessWidget {
  const StudyNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudyNote',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('StudyNote'),
        ),
        body: const Center(
          child: Text('Bienvenue dans StudyNote'),
        ),
      ),
    );
  }
}