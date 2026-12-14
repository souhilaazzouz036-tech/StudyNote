import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/course.dart';
import 'course_detail_screen.dart';
import 'tasks_screen.dart';
import 'calendar_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  static const List<Course> courses = [
    Course(
      name: 'Réseaux',
      description: 'Protocoles et commandes Cisco',
      iconName: 'network',
    ),
    Course(
      name: 'Base de données',
      description: 'SQL et modélisation',
      iconName: 'database',
    ),
    Course(
      name: 'Linux',
      description: 'Administration des systèmes',
      iconName: 'linux',
    ),
    Course(
      name: 'Windows Server',
      description: 'Services et infrastructure',
      iconName: 'windows',
    ),
  ];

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

          return Scaffold(
            appBar: AppBar(title: Text(title)),
            body: Center(child: Text(title)),
          );
        },
      ),
    );
  }

  Widget courseCard(BuildContext context, Course course) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CourseDetailScreen(
                course: course,
              ),
            ),
          );
        },
        child: Container(
          height: 96,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EBFC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/${course.iconName}.svg',
                    width: 26,
                    height: 26,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF19162C),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF827D95),
                      ),
                    ),
                  ],
                ),
              ),
              SvgPicture.asset(
                'assets/icons/arrow.svg',
                width: 16,
                height: 16,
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
                          'Mes cours',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF19162C),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Retrouve tes matières et tes ressources.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF827D95),
                          ),
                        ),
                        const SizedBox(height: 14),
                        ...courses.map(
                          (course) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: 14,
                            ),
                            child: courseCard(context, course),
                          ),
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
                        'nav_courses_active',
                        () {},
                        selected: true,
                      ),
                      navItem(
                        'Tâches',
                        'nav_tasks',
                        () => openPage(context, 'Tâches'),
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