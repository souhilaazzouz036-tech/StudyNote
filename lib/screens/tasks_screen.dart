import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/task.dart';
import 'courses_screen.dart';
import 'task_form_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  static final List<Task> tasks = [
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

  void toggleTask(Task task) {
    setState(() {
      task.isCompleted = !task.isCompleted;
    });
  }

  Future<void> addTask() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => const TaskFormScreen(),
      ),
    );

    if (newTask != null && mounted) {
      setState(() {
        tasks.add(newTask);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tâche ajoutée avec succès !'),
          backgroundColor: Color(0xFF7050D2),
        ),
      );
    }
  }

  Future<void> editTask(Task task) async {
    final updatedTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => TaskFormScreen(task: task),
      ),
    );

    if (updatedTask != null && mounted) {
      final index = tasks.indexWhere(
        (item) => item.id == updatedTask.id,
      );

      if (index == -1) {
        return;
      }

      setState(() {
        tasks[index] = updatedTask;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tâche modifiée avec succès !'),
          backgroundColor: Color(0xFF7050D2),
        ),
      );
    }
  }

  Future<void> deleteTask(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Supprimer la tâche ?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF19162C),
            ),
          ),
          content: Text(
            'Voulez-vous vraiment supprimer "${task.title}" ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDC2626),
                foregroundColor: Colors.white,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        tasks.removeWhere((item) => item.id == task.id);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tâche supprimée avec succès !'),
          backgroundColor: Color(0xFF7050D2),
        ),
      );
    }
  }

  void openPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(child: Text(title)),
        ),
      ),
    );
  }

  Widget taskCard(Task task) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        constraints: const BoxConstraints(minHeight: 62),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => toggleTask(task),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      if (task.isCompleted)
                        const Icon(
                          Icons.check_box_rounded,
                          color: Color(0xFF7050D2),
                          size: 24,
                        )
                      else
                        SvgPicture.asset(
                          'assets/icons/checkbox_empty.svg',
                          width: 24,
                          height: 24,
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF19162C),
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => editTask(task),
              tooltip: 'Modifier la tâche',
              icon: const Icon(
                Icons.edit,
                color: Color(0xFF7050D2),
                size: 22,
              ),
            ),
            IconButton(
              onPressed: () => deleteTask(task),
              tooltip: 'Supprimer la tâche',
              icon: const Icon(
                Icons.delete_outline,
                color: Color(0xFFDC2626),
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget addTaskButton() {
    return Material(
      color: const Color(0xFF7050D2),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: addTask,
        child: Container(
          height: 62,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/add.svg',
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              const Text(
                'Ajouter une tâche',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget emptyTasks() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.task_alt,
            size: 48,
            color: Color(0xFF7050D2),
          ),
          SizedBox(height: 12),
          Text(
            'Aucune tâche',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF19162C),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Ajoute une tâche pour organiser tes travaux.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF827D95),
            ),
          ),
        ],
      ),
    );
  }

  Widget navItem(
    String label,
    String iconName,
    VoidCallback onTap, {
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/$iconName.svg',
              width: 22,
              height: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: selected
                    ? const Color(0xFF7050D2)
                    : const Color(0xFF827D95),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FF),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 34,
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/logo.svg',
                                width: 25,
                                height: 25,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'StudyNote',
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF19162C),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          'Tâches',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF19162C),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Travaux à faire',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF737087),
                          ),
                        ),
                        const SizedBox(height: 14),
                        if (tasks.isEmpty) ...[
                          emptyTasks(),
                          const SizedBox(height: 14),
                        ],
                        ...tasks.map(
                          (task) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: 14,
                            ),
                            child: taskCard(task),
                          ),
                        ),
                        addTaskButton(),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      navItem(
                        'Accueil',
                        'nav_home_inactive',
                        () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
                      ),
                      navItem(
                        'Cours',
                        'nav_courses',
                        () {
                          final navigator = Navigator.of(context);

                          navigator.popUntil(
                            (route) => route.isFirst,
                          );

                          navigator.push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CoursesScreen(),
                            ),
                          );
                        },
                      ),
                      navItem(
                        'Tâches',
                        'nav_tasks_active',
                        () {},
                        selected: true,
                      ),
                      navItem(
                        'Calend.',
                        'nav_calendar',
                        () => openPage(context, 'Calendrier'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}