import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static SharedPreferences? _prefs;
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  static Future<SharedPreferences> _getPrefs() async {
    if (_prefs == null) {
      await init();
    }
    return _prefs!;
  }

  // Tasks
  static Future<void> saveTasks(List<Map<String, dynamic>> tasks) async {
    final prefs = await _getPrefs();
    await prefs.setString('tasks', jsonEncode(tasks));
  }

  static Future<List<Map<String, dynamic>>> getTasks() async {
    final prefs = await _getPrefs();
    final data = prefs.getString('tasks');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  // Calendar Events
  static Future<void> saveEvents(List<Map<String, dynamic>> events) async {
    final prefs = await _getPrefs();
    await prefs.setString('events', jsonEncode(events));
  }

  static Future<List<Map<String, dynamic>>> getEvents() async {
    final prefs = await _getPrefs();
    final data = prefs.getString('events');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  // Notifications
  static Future<void> saveNotifications(List<Map<String, dynamic>> notifications) async {
    final prefs = await _getPrefs();
    await prefs.setString('notifications', jsonEncode(notifications));
  }

  static Future<List<Map<String, dynamic>>> getNotifications() async {
    final prefs = await _getPrefs();
    final data = prefs.getString('notifications');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  // Pomodoro Sessions
  static Future<void> savePomodoroSessions(int sessions) async {
    final prefs = await _getPrefs();
    await prefs.setInt('pomodoro_sessions', sessions);
  }

  static Future<int> getPomodoroSessions() async {
    final prefs = await _getPrefs();
    return prefs.getInt('pomodoro_sessions') ?? 0;
  }

  // Clear all data (for logout)
  static Future<void> clearAll() async {
    final prefs = await _getPrefs();
    await prefs.clear();
  }
}
