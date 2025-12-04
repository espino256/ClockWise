import 'package:flutter/foundation.dart';
import '../models/calendar_event.dart';
import '../services/local_storage_service.dart';

class CalendarProvider with ChangeNotifier {
  List<CalendarEvent> _events = [];
  DateTime _selectedDate = DateTime.now();
  bool _isLoaded = false;

  List<CalendarEvent> get events => _events;
  DateTime get selectedDate => _selectedDate;

  CalendarProvider() {
    _loadFromCache();
  }

  Future<void> _loadFromCache() async {
    if (_isLoaded) return;
    try {
      final cached = await LocalStorageService.getEvents();
      _events = cached.map((json) => CalendarEvent(
        id: json['id'],
        title: json['title'],
        date: DateTime.parse(json['date']),
      )).toList();
      _isLoaded = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading events: $e');
    }
  }

  Future<void> _saveToCache() async {
    final data = _events.map((e) => {
      'id': e.id,
      'title': e.title,
      'date': e.date.toIso8601String(),
    }).toList();
    await LocalStorageService.saveEvents(data);
  }

  List<CalendarEvent> getEventsForDate(DateTime date) {
    return _events.where((event) {
      return event.date.year == date.year &&
          event.date.month == date.month &&
          event.date.day == date.day;
    }).toList();
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void addEvent(String title, DateTime date) {
    final event = CalendarEvent(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      date: date,
    );
    _events.add(event);
    _saveToCache();
    notifyListeners();
  }
}
