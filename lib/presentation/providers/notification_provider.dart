import 'package:flutter/material.dart';
import '../../core/services/notification_service.dart';

class NotificationProvider extends ChangeNotifier {
  final NotificationService _service = NotificationService();
  bool _initialized = false;
  bool _permissionGranted = false;

  bool get initialized => _initialized;
  bool get permissionGranted => _permissionGranted;

  Future<void> bootstrap() async {
    await _service.initialize();
    _initialized = true;
    _permissionGranted = await _service.requestPermissions();
    notifyListeners();
  }

  Future<void> requestPermissions() async {
    _permissionGranted = await _service.requestPermissions();
    notifyListeners();
  }

  Future<void> showStreakReminder(int currentStreak) async {
    if (!_permissionGranted) return;
    await _service.showStreakReminder(currentStreak);
  }

  Future<void> showAchievementUnlocked(String achievementName, String description) async {
    if (!_permissionGranted) return;
    await _service.showAchievementUnlocked(achievementName, description);
  }

  Future<void> showChallengeCompleted(String challengeName, int xpEarned) async {
    if (!_permissionGranted) return;
    await _service.showChallengeCompleted(challengeName, xpEarned);
  }

  Future<void> scheduleDailyReminder({int hour = 9, int minute = 0}) async {
    if (!_permissionGranted) return;
    await _service.scheduleDailyReminder(TimeOfDay(hour: hour, minute: minute));
  }

  Future<void> showClassificationSuccess(String label, String binColor, {int points = 15}) async {
    if (!_permissionGranted) return;
    await _service.showClassificationSuccess(label, binColor, points);
  }

  Future<void> showLowConfidenceAlert(String label) async {
    if (!_permissionGranted) return;
    await _service.showLowConfidenceAlert(label);
  }

  Future<void> cancelAllNotifications() async {
    await _service.cancelAll();
  }
}
