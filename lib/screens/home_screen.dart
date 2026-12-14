import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/study_card.dart';
import 'courses_screen.dart';
import 'tasks_screen.dart';
import 'calendar_screen.dart';
import 'focus_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          if (title == 'Mes cours') {
            return const CoursesScreen();
          }

          if (title == 'Tâches') {
            return const TasksScreen();
          }

          if (title == 'Calendrier') {
            return const CalendarScreen();
          }

          if (title == 'Mode concentration') {
            return const FocusScreen();
          }

          return Scaffold(
            appBar: AppBar(title: Text(title)),
            body: Center(child: Text(title)),
          );
        },
      ),
    );
  }

  Widget navItem(
    BuildContext context,
    String label,
    String iconName,
    String destination, {
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (!selected) {
            openPage(context, destination);
          }
        },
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
                                  fontWeight:
                                      FontWeight.bold,
                                  color:
                                      Color(0xFF19162C),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Bonjour Souhila,\nprête à réviser ?',
                          style: TextStyle(
                            fontSize: 28,
                            height: 34 / 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF19162C),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Retrouve tes cours, organise tes tâches '
                          'et prépare tes examens.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 20 / 14,
                            color: Color(0xFF827D95),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(18),
                          child: Image.asset(
                            'assets/images/study.png',
                            height: 158,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 10),
                        StudyCard(
                          title: 'Mes cours',
                          subtitle: 'Voir mes matières',
                          iconName: 'courses',
                          onTap: () => openPage(
                            context,
                            'Mes cours',
                          ),
                        ),
                        const SizedBox(height: 10),
                        StudyCard(
                          title: 'Tâches à faire',
                          subtitle:
                              'Organiser mes travaux',
                          iconName: 'tasks',
                          onTap: () => openPage(
                            context,
                            'Tâches',
                          ),
                        ),
                        const SizedBox(height: 10),
                        StudyCard(
                          title: 'Calendrier',
                          subtitle:
                              'Mes dates importantes',
                          iconName: 'calendar',
                          onTap: () => openPage(
                            context,
                            'Calendrier',
                          ),
                        ),
                        const SizedBox(height: 10),
                        StudyCard(
                          title: 'Concentration',
                          subtitle:
                              'Une session de 25 minutes',
                          iconName: 'focus',
                          highlighted: true,
                          onTap: () => openPage(
                            context,
                            'Mode concentration',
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
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      navItem(
                        context,
                        'Accueil',
                        'nav_home',
                        'Accueil',
                        selected: true,
                      ),
                      navItem(
                        context,
                        'Cours',
                        'nav_courses',
                        'Mes cours',
                      ),
                      navItem(
                        context,
                        'Tâches',
                        'nav_tasks',
                        'Tâches',
                      ),
                      navItem(
                        context,
                        'Calend.',
                        'nav_calendar',
                        'Calendrier',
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