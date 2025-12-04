import 'dart:async';
import 'package:flutter/foundation.dart';
import '../services/local_storage_service.dart';

enum PomodoroState { work, shortBreak, longBreak }

class PomodoroProvider with ChangeNotifier {
  PomodoroState _state = PomodoroState.work;
  int _remainingSeconds = 25 * 60;
  int _totalSeconds = 25 * 60;
  bool _isRunning = false;
  Timer? _timer;
  int _completedSessions = 0;
  int _sessionsUntilLongBreak = 4;
  bool _sessionJustCompleted = false;

  PomodoroState get state => _state;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  int get completedSessions => _completedSessions;
  bool get sessionJustCompleted => _sessionJustCompleted;

  PomodoroProvider() {
    _loadFromCache();
  }

  Future<void> _loadFromCache() async {
    try {
      _completedSessions = await LocalStorageService.getPomodoroSessions();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading pomodoro sessions: $e');
    }
  }

  Future<void> _saveToCache() async {
    await LocalStorageService.savePomodoroSessions(_completedSessions);
  }

  String get timeDisplay {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get progress {
    if (_totalSeconds == 0) return 0;
    return (_totalSeconds - _remainingSeconds) / _totalSeconds;
  }

  int _getDuration(PomodoroState state) {
    switch (state) {
      case PomodoroState.work:
        return 25 * 60;
      case PomodoroState.shortBreak:
        return 5 * 60;
      case PomodoroState.longBreak:
        return 15 * 60;
    }
  }

  void setSession(PomodoroState newState) {
    _timer?.cancel();
    _isRunning = false;
    _state = newState;
    _totalSeconds = _getDuration(newState);
    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  void setCustomDuration(int seconds) {
    if (_isRunning) return;
    _totalSeconds = seconds;
    _remainingSeconds = seconds;
    notifyListeners();
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _sessionJustCompleted = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        notifyListeners();
      } else {
        _onSessionComplete();
      }
    });
    notifyListeners();
  }

  void pause() {
    _isRunning = false;
    _timer?.cancel();
    notifyListeners();
  }

  void reset() {
    _isRunning = false;
    _timer?.cancel();
    _remainingSeconds = _totalSeconds;
    _sessionJustCompleted = false;
    notifyListeners();
  }

  void _onSessionComplete() {
    _timer?.cancel();
    _isRunning = false;
    _sessionJustCompleted = true;

    if (_state == PomodoroState.work) {
      _completedSessions++;
      _saveToCache();
      if (_completedSessions % _sessionsUntilLongBreak == 0) {
        _state = PomodoroState.longBreak;
        _totalSeconds = _getDuration(PomodoroState.longBreak);
      } else {
        _state = PomodoroState.shortBreak;
        _totalSeconds = _getDuration(PomodoroState.shortBreak);
      }
    } else {
      _state = PomodoroState.work;
      _totalSeconds = _getDuration(PomodoroState.work);
    }

    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  void clearCompletedFlag() {
    _sessionJustCompleted = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
