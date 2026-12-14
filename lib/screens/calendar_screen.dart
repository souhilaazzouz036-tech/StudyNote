import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import 'courses_screen.dart';
import 'tasks_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final TaskService taskService = TaskService();

  static const purple = Color(0xFF7050D2);
  static const dark = Color(0xFF19162C);
  static const grey = Color(0xFF827D95);

  DateTime currentMonth = DateTime.now();
  DateTime selectedDate = DateTime.now();

  List<Task> tasks = [];

  bool isLoading = true;
  bool hasError = false;

  int loadVersion = 0;

  final List<String> months = [
    'Janvier',
    'Février',
    'Mars',
    'Avril',
    'Mai',
    'Juin',
    'Juillet',
    'Août',
    'Septembre',
    'Octobre',
    'Novembre',
    'Décembre',
  ];

  final List<String> weekdays = [
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
    'Dimanche',
  ];

  @override
  void initState() {
    super.initState();

    taskService.addListener(refreshTasks);

    loadTasks();
  }

  @override
  void dispose() {
    taskService.removeListener(refreshTasks);
    super.dispose();
  }

  Future<void> refreshTasks() async {
    await loadTasks(showLoading: false);
  }

  Future<void> loadTasks({
    bool showLoading = true,
  }) async {
    final version = ++loadVersion;

    if (showLoading) {
      setState(() {
        isLoading = true;
        hasError = false;
      });
    }

    try {
      final savedTasks = await taskService.loadTasks();

      if (!mounted || version != loadVersion) return;

      setState(() {
        tasks = savedTasks;
        isLoading = false;
        hasError = false;
      });
    } catch (error) {
      if (!mounted || version != loadVersion) return;

      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

  bool sameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  List<Task> tasksForDate(DateTime date) {
    return tasks.where((task) {
      return sameDay(task.dueDate, date);
    }).toList();
  }

  void changeMonth(int amount) {
    setState(() {
      currentMonth = DateTime(
        currentMonth.year,
        currentMonth.month + amount,
        1,
      );

      selectedDate = currentMonth;
    });
  }

  String formatDate(DateTime date) {
    return '${weekdays[date.weekday - 1]} '
        '${date.day} '
        '${months[date.month - 1].toLowerCase()}';
  }

  Widget dayCell(int day) {
    final date = DateTime(
      currentMonth.year,
      currentMonth.month,
      day,
    );

    final isSelected = sameDay(date, selectedDate);
    final hasTasks = tasksForDate(date).isNotEmpty;

    return Material(
      color: isSelected ? purple : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            selectedDate = date;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: TextStyle(
                fontSize: 14,
                color: isSelected ? Colors.white : dark,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            if (hasTasks) ...[
              const SizedBox(height: 2),
              SvgPicture.asset(
                'assets/icons/deadline.svg',
                width: 4,
                height: 4,
                colorFilter: isSelected
                    ? const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      )
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget calendarCard() {
    final firstDay = DateTime(
      currentMonth.year,
      currentMonth.month,
      1,
    );

    final daysInMonth = DateTime(
      currentMonth.year,
      currentMonth.month + 1,
      0,
    ).day;

    final offset = firstDay.weekday - 1;

    final cellCount =
        ((offset + daysInMonth) / 7).ceil() * 7;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${months[currentMonth.month - 1]} '
                  '${currentMonth.year}',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: purple,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => changeMonth(-1),
                tooltip: 'Mois précédent',
                icon: const Icon(
                  Icons.chevron_left,
                  color: purple,
                ),
              ),
              IconButton(
                onPressed: () => changeMonth(1),
                tooltip: 'Mois suivant',
                icon: const Icon(
                  Icons.chevron_right,
                  color: purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Expanded(child: WeekdayLabel('L')),
              Expanded(child: WeekdayLabel('M')),
              Expanded(child: WeekdayLabel('M')),
              Expanded(child: WeekdayLabel('J')),
              Expanded(child: WeekdayLabel('V')),
              Expanded(child: WeekdayLabel('S')),
              Expanded(child: WeekdayLabel('D')),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cellCount,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 42,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              final day = index - offset + 1;

              if (day < 1 || day > daysInMonth) {
                return const SizedBox.shrink();
              }

              return dayCell(day);
            },
          ),
        ],
      ),
    );
  }

  Widget emptyDayCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      constraints: const BoxConstraints(minHeight: 92),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Aucune échéance prévue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Profite de ce temps pour réviser.',
            style: TextStyle(
              fontSize: 12,
              color: grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget eventCard(Task task) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            task.isCompleted
                ? Icons.check_circle
                : Icons.assignment_outlined,
            color: purple,
            size: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: dark,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  task.course,
                  style: const TextStyle(
                    fontSize: 13,
                    color: grey,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  task.isCompleted ? 'Terminée' : 'À faire',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: purple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void navigateTo(Widget screen) {
    final navigator = Navigator.of(context);

    navigator.popUntil((route) => route.isFirst);

    navigator.push(
      MaterialPageRoute(
        builder: (context) => screen,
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
                color: selected ? purple : grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedTasks = tasksForDate(selectedDate);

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
                                  color: dark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          'Calendrier',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: dark,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Tes échéances, en un coup d’œil.',
                          style: TextStyle(
                            fontSize: 14,
                            color: grey,
                          ),
                        ),
                        const SizedBox(height: 14),
                        if (isLoading)
                          const Center(
                            child: CircularProgressIndicator(
                              color: purple,
                            ),
                          )
                        else if (hasError)
                          Column(
                            children: [
                              const Text(
                                'Impossible de charger les échéances.',
                              ),
                              TextButton(
                                onPressed: () => loadTasks(),
                                child: const Text('Réessayer'),
                              ),
                            ],
                          )
                        else ...[
                          calendarCard(),
                          const SizedBox(height: 14),
                          const Text(
                            '●  Un travail est prévu à cette date',
                            style: TextStyle(
                              fontSize: 11,
                              color: grey,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            formatDate(selectedDate),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: dark,
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (selectedTasks.isEmpty)
                            emptyDayCard()
                          else
                            ...selectedTasks.map(eventCard),
                        ],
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
                        'nav_calendar_active',
                        () {},
                        selected: true,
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

class WeekdayLabel extends StatelessWidget {
  final String label;

  const WeekdayLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Color(0xFF827D95),
      ),
    );
  }
}