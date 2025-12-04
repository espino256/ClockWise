class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime createdAt;
  bool isRead;
  bool isDeleted;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.isDeleted = false,
  });
}
