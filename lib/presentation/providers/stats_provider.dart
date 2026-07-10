import "package:flutter/material.dart";
import "../../core/services/stats_service.dart";
import "../../data/models/achievement.dart";
import "../../data/models/stats.dart";

class StatsProvider extends ChangeNotifier {
  final StatsService _service = StatsService();
  Stats stats = Stats.empty();

  Future<void> bootstrap() async {
    stats = _service.load();
    _checkDailyReset();
    notifyListeners();
  }

  void _checkDailyReset() {
    final now = DateTime.now();
    final lastScan = stats.lastScanDate;
    
    if (lastScan != null) {
      final daysDiff = now.difference(lastScan).inDays;
      if (daysDiff >= 1) {
        // Reset daily items
        stats = stats.copyWith(dailyItems: 0);
        
        // Check if streak should be reset (more than 1 day)
        if (daysDiff > 1) {
          stats = stats.copyWith(streak: 0);
        }
      }
    }
  }

  void addClassification() {
    final now = DateTime.now();
    final xpGain = 10 + (stats.streak * 2); // Bonus XP for streak
    
    int newXP = stats.xp + xpGain;
    int newLevel = stats.level;
    
    // Level up logic
    while (newXP >= stats.xpToNextLevel) {
      newXP -= stats.xpToNextLevel;
      newLevel++;
    }
    
    // Update streak
    int newStreak = stats.streak;
    final lastScan = stats.lastScanDate;
    if (lastScan == null || now.difference(lastScan).inDays >= 1) {
      newStreak++;
    }
    
    stats = stats.copyWith(
      items: stats.items + 1,
      co2: stats.co2 + 0.12,
      points: stats.points + 15 + (stats.streak * 5),
      xp: newXP,
      level: newLevel,
      streak: newStreak,
      maxStreak: newStreak > stats.maxStreak ? newStreak : stats.maxStreak,
      dailyItems: stats.dailyItems + 1,
      totalScans: stats.totalScans + 1,
      lastScanDate: now,
    );
    
    _service.save(stats);
    notifyListeners();
  }

  void addXP(int amount) {
    int newXP = stats.xp + amount;
    int newLevel = stats.level;
    
    while (newXP >= stats.xpToNextLevel) {
      newXP -= stats.xpToNextLevel;
      newLevel++;
    }
    
    stats = stats.copyWith(
      xp: newXP,
      level: newLevel,
    );
    
    _service.save(stats);
    notifyListeners();
  }

  List<Achievement> get achievements => [
        Achievement("Recycler I", "Sort 10 items", stats.items >= 10),
        Achievement("Recycler II", "Sort 50 items", stats.items >= 50),
        Achievement("Recycler III", "Sort 100 items", stats.items >= 100),
        Achievement("Recycler IV", "Sort 500 items", stats.items >= 500),
        Achievement("Recycler V", "Sort 1000 items", stats.items >= 1000),
        Achievement("Streaker I", "5-day streak", stats.streak >= 5),
        Achievement("Streaker II", "10-day streak", stats.streak >= 10),
        Achievement("Streaker III", "30-day streak", stats.streak >= 30),
        Achievement("Gold Saver I", "Save 5kg CO₂", stats.co2 >= 5),
        Achievement("Gold Saver II", "Save 20kg CO₂", stats.co2 >= 20),
        Achievement("Gold Saver III", "Save 50kg CO₂", stats.co2 >= 50),
        Achievement("Level 5", "Reach level 5", stats.level >= 5),
        Achievement("Level 10", "Reach level 10", stats.level >= 10),
        Achievement("Level 25", "Reach level 25", stats.level >= 25),
        Achievement("Daily Hero", "Sort 10 items in one day", stats.dailyItems >= 10),
        Achievement("XP Master", "Earn 1000 XP", stats.xp >= 1000),
        Achievement("First Steps", "Complete your first scan", stats.totalScans >= 1),
        Achievement("Getting Started", "Sort 5 items", stats.items >= 5),
        Achievement("Eco Warrior", "Save 100kg CO₂", stats.co2 >= 100),
        Achievement("Consistency King", "60-day streak", stats.streak >= 60),
        Achievement("Century Club", "100-day streak", stats.maxStreak >= 100),
        Achievement("Super Scanner", "Complete 25 daily items", stats.dailyItems >= 25),
        Achievement("Elite Recycler", "Sort 2500 items", stats.items >= 2500),
        Achievement("Legend", "Reach level 50", stats.level >= 50),
        Achievement("Planet Protector", "Save 250kg CO₂", stats.co2 >= 250),
      ];

  // Challenges system
  List<Challenge> get dailyChallenges => [
        Challenge(
          title: "Morning Scanner",
          description: "Scan 3 items before noon",
          progress: stats.dailyItems.clamp(0, 3),
          target: 3,
          xpReward: 25,
        ),
        Challenge(
          title: "Eco Streak",
          description: "Maintain your daily streak",
          progress: stats.streak > 0 ? 1 : 0,
          target: 1,
          xpReward: 15,
        ),
        Challenge(
          title: "Sort & Save",
          description: "Scan 5 items today",
          progress: stats.dailyItems.clamp(0, 5),
          target: 5,
          xpReward: 35,
        ),
      ];

  List<Challenge> get weeklyChallenges => [
        Challenge(
          title: "Week Warrior",
          description: "Scan 20 items this week",
          progress: stats.dailyItems.clamp(0, 20),
          target: 20,
          xpReward: 100,
        ),
        Challenge(
          title: "Carbon Crusher",
          description: "Save 2kg CO₂ this week",
          progress: (stats.co2 % 2).clamp(0, 2).toInt(),
          target: 2,
          xpReward: 75,
        ),
      ];
}

class Challenge {
  final String title;
  final String description;
  final int progress;
  final int target;
  final int xpReward;
  
  Challenge({
    required this.title,
    required this.description,
    required this.progress,
    required this.target,
    required this.xpReward,
  });
  
  bool get isCompleted => progress >= target;
  double get progressPercent => (progress / target).clamp(0.0, 1.0);
}
