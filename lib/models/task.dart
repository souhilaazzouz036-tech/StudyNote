class Task {
  final String id;
  String title;
  String course;
  DateTime dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.course,
    required this.dueDate,
    this.isCompleted = false,
  });
}
