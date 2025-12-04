import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/local_storage_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoaded = false;

  List<Task> get tasks => _tasks;
  List<Task> get activeTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  TaskProvider() {
    _loadFromCache();
  }

  Future<void> _loadFromCache() async {
    if (_isLoaded) return;
    try {
      final cached = await LocalStorageService.getTasks();
      _tasks = cached.map((json) => Task(
        id: json['id'],
        title: json['title'],
        createdAt: DateTime.parse(json['createdAt']),
        isCompleted: json['isCompleted'] ?? false,
      )).toList();
      _isLoaded = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  Future<void> _saveToCache() async {
    final data = _tasks.map((t) => {
      'id': t.id,
      'title': t.title,
      'createdAt': t.createdAt.toIso8601String(),
      'isCompleted': t.isCompleted,
    }).toList();
    await LocalStorageService.saveTasks(data);
  }

  void addTask(String title) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      createdAt: DateTime.now(),
    );
    _tasks.insert(0, task);
    _saveToCache();
    notifyListeners();
  }

  void toggleTask(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    _saveToCache();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveToCache();
    notifyListeners();
  }
}
