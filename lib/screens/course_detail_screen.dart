import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/course.dart';
import 'tasks_screen.dart';
import 'calendar_screen.dart';
import 'notes_screen.dart';

class CourseDetailScreen extends StatelessWidget {
  final Course course;

  const CourseDetailScreen({
    super.key,
    required this.course,
  });

  void openPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          if (title == 'Tâches') {
            return const TasksScreen();
          }

          if (title == 'Calendrier') {
            return const CalendarScreen();
          }

          if (title == 'Notes et ressources') {
            return NotesScreen(course: course);
          }

          return Scaffold(
            appBar: AppBar(title: Text(title)),
            body: Center(child: Text(course.name)),
          );
        },
      ),
    );
  }

  Widget detailCard({
    required String title,
    String? subtitle,
    required String iconName,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: subtitle == null ? 62 : 78,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/$iconName.svg',
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF19162C),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF827D95),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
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
            constraints: const BoxConstraints(
              maxWidth: 390,
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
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
                          'Détail du cours',
                          style: TextStyle(
                            fontSize: 26,
                            height: 34 / 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF19162C),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          course.name,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 25 / 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6852C7),
                          ),
                        ),
                        const SizedBox(height: 14),
                        detailCard(
                          title: 'Résumé du cours',
                          subtitle: 'Les notions essentielles',
                          iconName: 'document',
                          onTap: () => openPage(
                            context,
                            'Notes et ressources',
                          ),
                        ),
                        const SizedBox(height: 14),
                        detailCard(
                          title: 'Documents / PDF',
                          subtitle: 'Mes supports de cours',
                          iconName: 'document',
                          onTap: () => openPage(
                            context,
                            'Notes et ressources',
                          ),
                        ),
                        const SizedBox(height: 14),
                        detailCard(
                          title: 'Mes notes',
                          subtitle: 'Retrouver mes ressources',
                          iconName: 'note',
                          onTap: () => openPage(
                            context,
                            'Notes et ressources',
                          ),
                        ),
                        const SizedBox(height: 14),
                        detailCard(
                          title: 'Prochain travail',
                          subtitle: 'Préparer le laboratoire',
                          iconName: 'document',
                          onTap: () => openPage(
                            context,
                            'Tâches',
                          ),
                        ),
                        const SizedBox(height: 14),
                        detailCard(
                          title: 'Retour aux cours',
                          iconName: 'back',
                          onTap: () => Navigator.pop(context),
                        ),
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
                    borderRadius:
                        BorderRadius.circular(18),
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
                        'nav_courses_active',
                        () => Navigator.pop(context),
                        selected: true,
                      ),
                      navItem(
                        'Tâches',
                        'nav_tasks',
                        () => openPage(
                          context,
                          'Tâches',
                        ),
                      ),
                      navItem(
                        'Calend.',
                        'nav_calendar',
                        () => openPage(
                          context,
                          'Calendrier',
                        ),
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