import 'package:flutter/foundation.dart';
import '../models/notification_item.dart';
import '../services/local_storage_service.dart';

class NotificationProvider with ChangeNotifier {
  List<NotificationItem> _notifications = [];
  bool _isLoaded = false;

  List<NotificationItem> get notifications =>
      _notifications.where((n) => !n.isDeleted).toList();
  
  List<NotificationItem> get deletedNotifications =>
      _notifications.where((n) => n.isDeleted).toList();

  int get unreadCount =>
      _notifications.where((n) => !n.isRead && !n.isDeleted).length;

  NotificationProvider() {
    _loadFromCache();
  }

  Future<void> _loadFromCache() async {
    if (_isLoaded) return;
    try {
      final cached = await LocalStorageService.getNotifications();
      _notifications = cached.map((json) => NotificationItem(
        id: json['id'],
        title: json['title'],
        message: json['message'],
        createdAt: DateTime.parse(json['createdAt']),
        isRead: json['isRead'] ?? false,
        isDeleted: json['isDeleted'] ?? false,
      )).toList();
      _isLoaded = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading notifications: $e');
    }
  }

  Future<void> _saveToCache() async {
    final data = _notifications.map((n) => {
      'id': n.id,
      'title': n.title,
      'message': n.message,
      'createdAt': n.createdAt.toIso8601String(),
      'isRead': n.isRead,
      'isDeleted': n.isDeleted,
    }).toList();
    await LocalStorageService.saveNotifications(data);
  }

  void addNotification(String title, String message) {
    final notification = NotificationItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      createdAt: DateTime.now(),
    );
    _notifications.insert(0, notification);
    _saveToCache();
    notifyListeners();
  }

  void markAsRead(String id) {
    final notification = _notifications.firstWhere((n) => n.id == id);
    notification.isRead = true;
    _saveToCache();
    notifyListeners();
  }

  void deleteNotification(String id) {
    final notification = _notifications.firstWhere((n) => n.id == id);
    notification.isDeleted = true;
    _saveToCache();
    notifyListeners();
  }

  void restoreNotification(String id) {
    final notification = _notifications.firstWhere((n) => n.id == id);
    notification.isDeleted = false;
    _saveToCache();
    notifyListeners();
  }
}
