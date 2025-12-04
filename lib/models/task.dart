class Task {
  final String id;
  final String title;
  final DateTime createdAt;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.createdAt,
    this.isCompleted = false,
  });
}
