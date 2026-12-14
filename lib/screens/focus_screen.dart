import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'courses_screen.dart';
import 'tasks_screen.dart';
import 'calendar_screen.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  static const purple = Color(0xFF7050D2);
  static const dark = Color(0xFF19162C);
  static const grey = Color(0xFF827D95);

  static const int totalSeconds = 25 * 60;

  final Stopwatch stopwatch = Stopwatch();

  Timer? timer;

  int remainingSeconds = totalSeconds;

  bool isRunning = false;
  bool isFinished = false;

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void startTimer() {
    if (isRunning) return;

    if (remainingSeconds == 0) {
      resetTimer();
    }

    stopwatch.start();

    setState(() {
      isRunning = true;
      isFinished = false;
    });

    timer?.cancel();

    timer = Timer.periodic(
      const Duration(milliseconds: 200),
      (_) => updateTimer(),
    );
  }

  void updateTimer() {
    if (!mounted) return;

    final seconds = totalSeconds -
        stopwatch.elapsed.inSeconds;

    if (seconds <= 0) {
      finishTimer();
      return;
    }

    if (seconds != remainingSeconds) {
      setState(() {
        remainingSeconds = seconds;
      });
    }
  }

  void pauseTimer() {
    if (!isRunning) return;

    stopwatch.stop();
    timer?.cancel();

    updateTimer();

    setState(() {
      isRunning = false;
    });
  }

  void resetTimer() {
    timer?.cancel();

    stopwatch.stop();
    stopwatch.reset();

    setState(() {
      remainingSeconds = totalSeconds;
      isRunning = false;
      isFinished = false;
    });
  }

  void finishTimer() {
    timer?.cancel();
    stopwatch.stop();

    if (!mounted || isFinished) return;

    setState(() {
      remainingSeconds = 0;
      isRunning = false;
      isFinished = true;
    });

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Session terminée !',
            style: TextStyle(
              color: purple,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Bravo ! Tu as terminé ta session de '
            'concentration de 25 minutes. '
            'Prends quelques minutes de repos.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Fermer'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                resetTimer();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Nouvelle session'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    stopwatch.stop();
    super.dispose();
  }

  void returnHome() {
    Navigator.popUntil(
      context,
      (route) => route.isFirst,
    );
  }

  void navigateTo(Widget screen) {
    final navigator = Navigator.of(context);

    navigator.popUntil(
      (route) => route.isFirst,
    );

    navigator.push(
      MaterialPageRoute(
        builder: (context) => screen,
      ),
    );
  }

  Widget timerCard() {
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            formattedTime,
            style: const TextStyle(
              fontSize: 64,
              height: 87 / 64,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6852C7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isFinished
                ? 'SESSION TERMINÉE'
                : isRunning
                    ? 'SESSION EN COURS'
                    : remainingSeconds == totalSeconds
                        ? '25 MINUTES POUR AVANCER'
                        : 'SESSION EN PAUSE',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF737087),
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: (totalSeconds - remainingSeconds) /
                  totalSeconds,
              color: purple,
              backgroundColor: const Color(0xFFECE6FC),
            ),
          ),
        ],
      ),
    );
  }

  Widget actionCard({
    required String title,
    String? subtitle,
    String? iconName,
    IconData? icon,
    required VoidCallback? onTap,
    bool highlighted = false,
  }) {
    return Material(
      color: highlighted ? purple : Colors.white,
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
              if (iconName != null)
                SvgPicture.asset(
                  'assets/icons/$iconName.svg',
                  width: 24,
                  height: 24,
                )
              else
                Icon(
                  icon,
                  color: highlighted
                      ? Colors.white
                      : purple,
                  size: 24,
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
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: highlighted
                            ? Colors.white
                            : dark,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: highlighted
                              ? Colors.white
                              : grey,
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
    VoidCallback onTap,
  ) {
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
              style: const TextStyle(
                fontSize: 11,
                color: grey,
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
                        const SizedBox(height: 70),
                        const Text(
                          'Mode concentration',
                          style: TextStyle(
                            fontSize: 26,
                            height: 34 / 26,
                            fontWeight: FontWeight.bold,
                            color: dark,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Session d’étude',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF737087),
                          ),
                        ),
                        const SizedBox(height: 14),
                        timerCard(),
                        const SizedBox(height: 14),
                        actionCard(
                          title: isRunning
                              ? 'En cours'
                              : remainingSeconds == totalSeconds ||
                                      isFinished
                                  ? 'Démarrer'
                                  : 'Reprendre',
                          subtitle:
                              'Session de concentration',
                          iconName: 'play',
                          highlighted: true,
                          onTap:
                              isRunning ? null : startTimer,
                        ),
                        const SizedBox(height: 14),
                        actionCard(
                          title: 'Pause',
                          iconName: 'pause',
                          onTap:
                              isRunning ? pauseTimer : null,
                        ),
                        const SizedBox(height: 14),
                        actionCard(
                          title: 'Réinitialiser',
                          icon: Icons.restart_alt,
                          onTap: resetTimer,
                        ),
                        const SizedBox(height: 14),
                        actionCard(
                          title: 'Retour à l’accueil',
                          iconName: 'back',
                          onTap: returnHome,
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
                        returnHome,
                      ),
                      navItem(
                        'Cours',
                        'nav_courses',
                        () => navigateTo(
                          const CoursesScreen(),
                        ),
                      ),
                      navItem(
                        'Tâches',
                        'nav_tasks',
                        () => navigateTo(
                          const TasksScreen(),
                        ),
                      ),
                      navItem(
                        'Calend.',
                        'nav_calendar',
                        () => navigateTo(
                          const CalendarScreen(),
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