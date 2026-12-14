import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskService extends ChangeNotifier {
  static final TaskService _instance = TaskService._internal();

  factory TaskService() {
    return _instance;
  }

  TaskService._internal();

  static const String storageKey = 'studynote_tasks';

  final SharedPreferencesAsync preferences =
      SharedPreferencesAsync();

  Future<void> saveTasks(List<Task> tasks) async {
    final String data = jsonEncode(
      tasks.map((task) => task.toJson()).toList(),
    );

    await preferences.setString(storageKey, data);

    notifyListeners();
  }

  Future<List<Task>> loadTasks() async {
    final String? data =
        await preferences.getString(storageKey);

    if (data == null) {
      final initialTasks = [
        Task(
          id: '1',
          title: 'SQL — exercices',
          course: 'Base de données',
          dueDate: DateTime(2026, 10, 10),
        ),
        Task(
          id: '2',
          title: 'Réseaux — laboratoire',
          course: 'Réseaux',
          dueDate: DateTime(2026, 10, 12),
        ),
        Task(
          id: '3',
          title: 'Linux — quiz',
          course: 'Linux',
          dueDate: DateTime(2026, 10, 15),
        ),
      ];

      await preferences.setString(
        storageKey,
        jsonEncode(
          initialTasks.map((task) => task.toJson()).toList(),
        ),
      );

      return initialTasks;
    }

    final List<dynamic> decoded = jsonDecode(data);

    return decoded.map((item) {
      return Task.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }
}