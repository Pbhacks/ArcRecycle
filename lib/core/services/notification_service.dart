import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  final Box _box = Hive.box('notifications');
  bool _initialized = false;

  // Notification channel IDs
  static const String _streakChannelId = 'streak_reminders';
  static const String _challengeChannelId = 'challenge_alerts';
  static const String _achievementChannelId = 'achievement_unlocked';
  static const String _dailyChannelId = 'daily_tips';

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // v20 API - all named parameters
    await _notifications.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Create notification channels for Android
    await _createNotificationChannels();
    
    _initialized = true;
  }

  Future<void> _createNotificationChannels() async {
    final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _streakChannelId,
          'Streak Reminders',
          description: 'Reminders to maintain your recycling streak',
          importance: Importance.high,
        ),
      );

      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _challengeChannelId,
          'Challenge Alerts',
          description: 'Notifications about challenge progress and completion',
          importance: Importance.high,
        ),
      );

      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _achievementChannelId,
          'Achievement Unlocked',
          description: 'Notifications when you unlock achievements',
          importance: Importance.max,
        ),
      );

      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _dailyChannelId,
          'Daily Tips',
          description: 'Daily recycling tips and reminders',
          importance: Importance.defaultImportance,
        ),
      );
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - navigate to appropriate screen
    debugPrint('Notification tapped: ${response.payload}');
  }

  // Request permissions
  Future<bool> requestPermissions() async {
    final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    
    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      await _box.put('notifications_enabled', granted ?? false);
      return granted ?? false;
    }
    
    final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    
    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      await _box.put('notifications_enabled', granted ?? false);
      return granted ?? false;
    }
    
    return false;
  }

  bool get notificationsEnabled => _box.get('notifications_enabled', defaultValue: false);

  // Streak reminder notification
  Future<void> showStreakReminder(int currentStreak) async {
    if (!notificationsEnabled) return;

    await _notifications.show(
      id: 1,
      title: '🔥 Don\'t break your streak!',
      body: 'You\'re on a $currentStreak day streak! Scan an item today to keep it going.',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _streakChannelId,
          'Streak Reminders',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFFE91E8C),
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: 'streak_reminder',
    );
  }

  // Achievement unlocked notification
  Future<void> showAchievementUnlocked(String achievementName, String description) async {
    if (!notificationsEnabled) return;

    await _notifications.show(
      id: 2,
      title: '🏆 Achievement Unlocked!',
      body: '$achievementName: $description',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _achievementChannelId,
          'Achievement Unlocked',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFFFFD700),
          importance: Importance.max,
          priority: Priority.max,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: 'achievement:$achievementName',
    );
  }

  // Challenge completed notification
  Future<void> showChallengeCompleted(String challengeName, int xpReward) async {
    if (!notificationsEnabled) return;

    await _notifications.show(
      id: 3,
      title: '✅ Challenge Complete!',
      body: '$challengeName completed! You earned $xpReward XP.',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _challengeChannelId,
          'Challenge Alerts',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFF4CAF50),
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: 'challenge:$challengeName',
    );
  }

  // Schedule daily reminder
  Future<void> scheduleDailyReminder(TimeOfDay time) async {
    if (!notificationsEnabled) return;

    await _notifications.zonedSchedule(
      id: 100,
      title: '🌱 Time to Recycle!',
      body: 'Don\'t forget to scan and sort your recyclables today.',
      scheduledDate: _nextInstanceOfTime(time),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _dailyChannelId,
          'Daily Tips',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFF00BCD4),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'daily_reminder',
    );

    await _box.put('daily_reminder_hour', time.hour);
    await _box.put('daily_reminder_minute', time.minute);
  }

  tz.TZDateTime _nextInstanceOfTime(TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  // Cancel all notifications
  Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }

  // Show instant notification for classification success
  Future<void> showClassificationSuccess(String itemType, String bin, int points) async {
    if (!notificationsEnabled) return;

    await _notifications.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: '♻️ Item Sorted!',
      body: '$itemType goes in $bin. +$points points!',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _achievementChannelId,
          'Achievement Unlocked',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFF4CAF50),
          importance: Importance.low,
          priority: Priority.low,
          autoCancel: true,
          timeoutAfter: 3000,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
        ),
      ),
    );
  }

  // Show low confidence warning
  Future<void> showLowConfidenceAlert(String detectedItem) async {
    await _notifications.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: '⚠️ Low Confidence Detection',
      body: 'The detected "$detectedItem" might not be accurate. Please verify manually.',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _challengeChannelId,
          'Challenge Alerts',
          icon: '@mipmap/ic_launcher',
          color: const Color(0xFFFF9800),
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
        ),
      ),
    );
  }
}
