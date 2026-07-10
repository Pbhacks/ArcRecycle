import "dart:math";
import "package:flutter/material.dart";
import "../../core/config/premium_themes.dart";

// ============================================================================
// ENHANCED ACHIEVEMENT MODEL
// ============================================================================

enum AchievementRarity {
  common,
  rare,
  epic,
  legendary,
  mythic,
}

extension AchievementRarityExtension on AchievementRarity {
  String get displayName {
    switch (this) {
      case AchievementRarity.common:
        return "Common";
      case AchievementRarity.rare:
        return "Rare";
      case AchievementRarity.epic:
        return "Epic";
      case AchievementRarity.legendary:
        return "Legendary";
      case AchievementRarity.mythic:
        return "Mythic";
    }
  }

  Color get color {
    switch (this) {
      case AchievementRarity.common:
        return Colors.grey;
      case AchievementRarity.rare:
        return Colors.blue;
      case AchievementRarity.epic:
        return Colors.purple;
      case AchievementRarity.legendary:
        return PremiumColors.gold500;
      case AchievementRarity.mythic:
        return PremiumColors.ruby;
    }
  }

  int get xpMultiplier {
    switch (this) {
      case AchievementRarity.common:
        return 1;
      case AchievementRarity.rare:
        return 2;
      case AchievementRarity.epic:
        return 3;
      case AchievementRarity.legendary:
        return 5;
      case AchievementRarity.mythic:
        return 10;
    }
  }
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final AchievementRarity rarity;
  final int xpReward;
  final bool unlocked;
  final double progress;
  final int target;
  final int current;
  final String? unlockedAt;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.rarity,
    required this.xpReward,
    this.unlocked = false,
    this.progress = 0,
    this.target = 1,
    this.current = 0,
    this.unlockedAt,
  });

  Achievement copyWith({
    bool? unlocked,
    double? progress,
    int? current,
    String? unlockedAt,
  }) {
    return Achievement(
      id: id,
      title: title,
      description: description,
      icon: icon,
      rarity: rarity,
      xpReward: xpReward,
      unlocked: unlocked ?? this.unlocked,
      progress: progress ?? this.progress,
      target: target,
      current: current ?? this.current,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

// ============================================================================
// CHALLENGE MODEL
// ============================================================================

enum ChallengeType {
  daily,
  weekly,
  seasonal,
  special,
}

extension ChallengeTypeExtension on ChallengeType {
  String get displayName {
    switch (this) {
      case ChallengeType.daily:
        return "Daily";
      case ChallengeType.weekly:
        return "Weekly";
      case ChallengeType.seasonal:
        return "Seasonal";
      case ChallengeType.special:
        return "Special";
    }
  }

  Color get color {
    switch (this) {
      case ChallengeType.daily:
        return Colors.green;
      case ChallengeType.weekly:
        return Colors.blue;
      case ChallengeType.seasonal:
        return PremiumColors.gold500;
      case ChallengeType.special:
        return PremiumColors.ruby;
    }
  }

  IconData get icon {
    switch (this) {
      case ChallengeType.daily:
        return Icons.today;
      case ChallengeType.weekly:
        return Icons.calendar_view_week;
      case ChallengeType.seasonal:
        return Icons.eco;
      case ChallengeType.special:
        return Icons.star;
    }
  }
}

class Challenge {
  final String id;
  final String title;
  final String description;
  final ChallengeType type;
  final int xpReward;
  final int target;
  final int current;
  final DateTime expiresAt;
  final bool completed;
  final IconData icon;
  final List<String>? bonusRewards;

  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.xpReward,
    required this.target,
    required this.current,
    required this.expiresAt,
    this.completed = false,
    this.icon = Icons.flag,
    this.bonusRewards,
  });

  double get progress => (current / target).clamp(0.0, 1.0);

  String get timeRemaining {
    final diff = expiresAt.difference(DateTime.now());
    if (diff.inDays > 0) return "${diff.inDays}d ${diff.inHours % 24}h";
    if (diff.inHours > 0) return "${diff.inHours}h ${diff.inMinutes % 60}m";
    if (diff.inMinutes > 0) return "${diff.inMinutes}m";
    return "Expired";
  }

  Challenge copyWith({
    int? current,
    bool? completed,
  }) {
    return Challenge(
      id: id,
      title: title,
      description: description,
      type: type,
      xpReward: xpReward,
      target: target,
      current: current ?? this.current,
      expiresAt: expiresAt,
      completed: completed ?? this.completed,
      icon: icon,
      bonusRewards: bonusRewards,
    );
  }
}

// ============================================================================
// MISSION MODEL
// ============================================================================

class Mission {
  final String id;
  final String title;
  final String description;
  final List<MissionObjective> objectives;
  final int totalXP;
  final String? reward;
  final bool completed;

  const Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.objectives,
    required this.totalXP,
    this.reward,
    this.completed = false,
  });

  double get progress {
    if (objectives.isEmpty) return 0;
    final completedCount = objectives.where((o) => o.completed).length;
    return completedCount / objectives.length;
  }
}

class MissionObjective {
  final String id;
  final String description;
  final int target;
  final int current;
  final bool completed;

  const MissionObjective({
    required this.id,
    required this.description,
    required this.target,
    required this.current,
    this.completed = false,
  });

  double get progress => (current / target).clamp(0.0, 1.0);
}

// ============================================================================
// LEADERBOARD ENTRY
// ============================================================================

class LeaderboardEntry {
  final String rank;
  final String username;
  final String avatar;
  final int score;
  final int level;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.username,
    required this.avatar,
    required this.score,
    required this.level,
    this.isCurrentUser = false,
  });
}

// ============================================================================
// ENHANCED STATS MODEL
// ============================================================================

class GameStats {
  final int items;
  final double co2;
  final int streak;
  final int maxStreak;
  final int points;
  final int level;
  final int xp;
  final int xpToNextLevel;
  final int totalXP;
  final int dailyItems;
  final int weeklyItems;
  final DateTime lastSortDate;
  final Map<String, int> wasteTypeCounts;
  final int achievementsUnlocked;
  final int challengesCompleted;
  final double accuracy;

  const GameStats({
    required this.items,
    required this.co2,
    required this.streak,
    required this.maxStreak,
    required this.points,
    required this.level,
    required this.xp,
    required this.xpToNextLevel,
    required this.totalXP,
    required this.dailyItems,
    required this.weeklyItems,
    required this.lastSortDate,
    required this.wasteTypeCounts,
    required this.achievementsUnlocked,
    required this.challengesCompleted,
    required this.accuracy,
  });

  factory GameStats.initial() => GameStats(
        items: 0,
        co2: 0,
        streak: 0,
        maxStreak: 0,
        points: 0,
        level: 1,
        xp: 0,
        xpToNextLevel: 100,
        totalXP: 0,
        dailyItems: 0,
        weeklyItems: 0,
        lastSortDate: DateTime.now(),
        wasteTypeCounts: {},
        achievementsUnlocked: 0,
        challengesCompleted: 0,
        accuracy: 0,
      );

  double get levelProgress => xp / xpToNextLevel;

  String get rankTitle {
    if (level >= 50) return "♕ Eco Legend";
    if (level >= 40) return "★ Sustainability Master";
    if (level >= 30) return "✦ Green Champion";
    if (level >= 20) return "☆ Eco Warrior";
    if (level >= 10) return "◆ Recycling Pro";
    if (level >= 5) return "◇ Eco Enthusiast";
    return "○ Beginner";
  }

  GameStats copyWith({
    int? items,
    double? co2,
    int? streak,
    int? maxStreak,
    int? points,
    int? level,
    int? xp,
    int? xpToNextLevel,
    int? totalXP,
    int? dailyItems,
    int? weeklyItems,
    DateTime? lastSortDate,
    Map<String, int>? wasteTypeCounts,
    int? achievementsUnlocked,
    int? challengesCompleted,
    double? accuracy,
  }) {
    return GameStats(
      items: items ?? this.items,
      co2: co2 ?? this.co2,
      streak: streak ?? this.streak,
      maxStreak: maxStreak ?? this.maxStreak,
      points: points ?? this.points,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      xpToNextLevel: xpToNextLevel ?? this.xpToNextLevel,
      totalXP: totalXP ?? this.totalXP,
      dailyItems: dailyItems ?? this.dailyItems,
      weeklyItems: weeklyItems ?? this.weeklyItems,
      lastSortDate: lastSortDate ?? this.lastSortDate,
      wasteTypeCounts: wasteTypeCounts ?? this.wasteTypeCounts,
      achievementsUnlocked: achievementsUnlocked ?? this.achievementsUnlocked,
      challengesCompleted: challengesCompleted ?? this.challengesCompleted,
      accuracy: accuracy ?? this.accuracy,
    );
  }
}

// ============================================================================
// PREDEFINED ACHIEVEMENTS
// ============================================================================

List<Achievement> getDefaultAchievements(GameStats stats) {
  return [
    // Sorting achievements
    Achievement(
      id: "first_sort",
      title: "First Step",
      description: "Sort your first item",
      icon: Icons.check_circle,
      rarity: AchievementRarity.common,
      xpReward: 50,
      target: 1,
      current: stats.items,
      unlocked: stats.items >= 1,
    ),
    Achievement(
      id: "sort_10",
      title: "Getting Started",
      description: "Sort 10 items",
      icon: Icons.recycling,
      rarity: AchievementRarity.common,
      xpReward: 100,
      target: 10,
      current: stats.items,
      unlocked: stats.items >= 10,
    ),
    Achievement(
      id: "sort_50",
      title: "Recycler",
      description: "Sort 50 items",
      icon: Icons.recycling,
      rarity: AchievementRarity.rare,
      xpReward: 250,
      target: 50,
      current: stats.items,
      unlocked: stats.items >= 50,
    ),
    Achievement(
      id: "sort_100",
      title: "Eco Warrior",
      description: "Sort 100 items",
      icon: Icons.shield,
      rarity: AchievementRarity.rare,
      xpReward: 500,
      target: 100,
      current: stats.items,
      unlocked: stats.items >= 100,
    ),
    Achievement(
      id: "sort_500",
      title: "Planet Protector",
      description: "Sort 500 items",
      icon: Icons.public,
      rarity: AchievementRarity.epic,
      xpReward: 1000,
      target: 500,
      current: stats.items,
      unlocked: stats.items >= 500,
    ),
    Achievement(
      id: "sort_1000",
      title: "Sustainability Champion",
      description: "Sort 1000 items",
      icon: Icons.emoji_events,
      rarity: AchievementRarity.legendary,
      xpReward: 2500,
      target: 1000,
      current: stats.items,
      unlocked: stats.items >= 1000,
    ),
    Achievement(
      id: "sort_5000",
      title: "Eco Legend",
      description: "Sort 5000 items",
      icon: Icons.workspace_premium,
      rarity: AchievementRarity.mythic,
      xpReward: 10000,
      target: 5000,
      current: stats.items,
      unlocked: stats.items >= 5000,
    ),

    // Streak achievements
    Achievement(
      id: "streak_3",
      title: "Getting Consistent",
      description: "Maintain a 3-day streak",
      icon: Icons.local_fire_department,
      rarity: AchievementRarity.common,
      xpReward: 75,
      target: 3,
      current: stats.streak,
      unlocked: stats.maxStreak >= 3,
    ),
    Achievement(
      id: "streak_7",
      title: "Week Warrior",
      description: "Maintain a 7-day streak",
      icon: Icons.local_fire_department,
      rarity: AchievementRarity.rare,
      xpReward: 200,
      target: 7,
      current: stats.streak,
      unlocked: stats.maxStreak >= 7,
    ),
    Achievement(
      id: "streak_30",
      title: "Monthly Champion",
      description: "Maintain a 30-day streak",
      icon: Icons.whatshot,
      rarity: AchievementRarity.epic,
      xpReward: 1000,
      target: 30,
      current: stats.streak,
      unlocked: stats.maxStreak >= 30,
    ),
    Achievement(
      id: "streak_100",
      title: "Unstoppable",
      description: "Maintain a 100-day streak",
      icon: Icons.whatshot,
      rarity: AchievementRarity.legendary,
      xpReward: 5000,
      target: 100,
      current: stats.streak,
      unlocked: stats.maxStreak >= 100,
    ),
    Achievement(
      id: "streak_365",
      title: "Year of Green",
      description: "Maintain a 365-day streak",
      icon: Icons.diamond,
      rarity: AchievementRarity.mythic,
      xpReward: 25000,
      target: 365,
      current: stats.streak,
      unlocked: stats.maxStreak >= 365,
    ),

    // CO2 achievements
    Achievement(
      id: "co2_1",
      title: "Carbon Saver",
      description: "Save 1kg of CO₂",
      icon: Icons.cloud,
      rarity: AchievementRarity.common,
      xpReward: 100,
      target: 1,
      current: stats.co2.toInt(),
      unlocked: stats.co2 >= 1,
    ),
    Achievement(
      id: "co2_10",
      title: "Green Hero",
      description: "Save 10kg of CO₂",
      icon: Icons.cloud_done,
      rarity: AchievementRarity.rare,
      xpReward: 500,
      target: 10,
      current: stats.co2.toInt(),
      unlocked: stats.co2 >= 10,
    ),
    Achievement(
      id: "co2_50",
      title: "Climate Champion",
      description: "Save 50kg of CO₂",
      icon: Icons.eco,
      rarity: AchievementRarity.epic,
      xpReward: 1500,
      target: 50,
      current: stats.co2.toInt(),
      unlocked: stats.co2 >= 50,
    ),
    Achievement(
      id: "co2_100",
      title: "Planet Guardian",
      description: "Save 100kg of CO₂",
      icon: Icons.public,
      rarity: AchievementRarity.legendary,
      xpReward: 5000,
      target: 100,
      current: stats.co2.toInt(),
      unlocked: stats.co2 >= 100,
    ),

    // Level achievements
    Achievement(
      id: "level_5",
      title: "Rising Star",
      description: "Reach level 5",
      icon: Icons.star,
      rarity: AchievementRarity.common,
      xpReward: 150,
      target: 5,
      current: stats.level,
      unlocked: stats.level >= 5,
    ),
    Achievement(
      id: "level_10",
      title: "Dedicated Recycler",
      description: "Reach level 10",
      icon: Icons.star,
      rarity: AchievementRarity.rare,
      xpReward: 400,
      target: 10,
      current: stats.level,
      unlocked: stats.level >= 10,
    ),
    Achievement(
      id: "level_25",
      title: "Eco Expert",
      description: "Reach level 25",
      icon: Icons.stars,
      rarity: AchievementRarity.epic,
      xpReward: 1000,
      target: 25,
      current: stats.level,
      unlocked: stats.level >= 25,
    ),
    Achievement(
      id: "level_50",
      title: "Sustainability Master",
      description: "Reach level 50",
      icon: Icons.auto_awesome,
      rarity: AchievementRarity.legendary,
      xpReward: 5000,
      target: 50,
      current: stats.level,
      unlocked: stats.level >= 50,
    ),

    // Special achievements
    Achievement(
      id: "perfectionist",
      title: "Perfectionist",
      description: "Achieve 95% accuracy over 50+ items",
      icon: Icons.verified,
      rarity: AchievementRarity.legendary,
      xpReward: 2000,
      target: 95,
      current: (stats.accuracy * 100).toInt(),
      unlocked: stats.accuracy >= 0.95 && stats.items >= 50,
    ),
    Achievement(
      id: "diverse_recycler",
      title: "Diverse Recycler",
      description: "Sort all waste types",
      icon: Icons.category,
      rarity: AchievementRarity.rare,
      xpReward: 300,
      target: 6,
      current: stats.wasteTypeCounts.keys.length,
      unlocked: stats.wasteTypeCounts.keys.length >= 6,
    ),
  ];
}

// ============================================================================
// GENERATE CHALLENGES
// ============================================================================

List<Challenge> generateDailyChallenges() {
  final now = DateTime.now();
  final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
  final random = Random();
  
  final dailyTargets = [3, 5, 7, 10];
  final target = dailyTargets[random.nextInt(dailyTargets.length)];
  
  return [
    Challenge(
      id: "daily_sort_${now.day}",
      title: "Daily Sorter",
      description: "Sort $target items today",
      type: ChallengeType.daily,
      xpReward: target * 20,
      target: target,
      current: 0,
      expiresAt: endOfDay,
      icon: Icons.recycling,
    ),
    Challenge(
      id: "daily_streak_${now.day}",
      title: "Keep the Streak",
      description: "Maintain your sorting streak",
      type: ChallengeType.daily,
      xpReward: 50,
      target: 1,
      current: 0,
      expiresAt: endOfDay,
      icon: Icons.local_fire_department,
    ),
  ];
}

List<Challenge> generateWeeklyChallenges() {
  final now = DateTime.now();
  final endOfWeek = now.add(Duration(days: 7 - now.weekday));
  
  return [
    Challenge(
      id: "weekly_sort_${now.weekOfYear}",
      title: "Weekly Warrior",
      description: "Sort 30 items this week",
      type: ChallengeType.weekly,
      xpReward: 500,
      target: 30,
      current: 0,
      expiresAt: endOfWeek,
      icon: Icons.calendar_view_week,
      bonusRewards: ["2x XP for 24 hours"],
    ),
    Challenge(
      id: "weekly_plastic_${now.weekOfYear}",
      title: "Plastic Fighter",
      description: "Sort 10 plastic items",
      type: ChallengeType.weekly,
      xpReward: 200,
      target: 10,
      current: 0,
      expiresAt: endOfWeek,
      icon: Icons.water_drop,
    ),
    Challenge(
      id: "weekly_streak_${now.weekOfYear}",
      title: "7-Day Streak",
      description: "Sort items every day this week",
      type: ChallengeType.weekly,
      xpReward: 750,
      target: 7,
      current: 0,
      expiresAt: endOfWeek,
      icon: Icons.whatshot,
      bonusRewards: ["Exclusive badge"],
    ),
  ];
}

extension DateTimeExtension on DateTime {
  int get weekOfYear {
    final firstDayOfYear = DateTime(year, 1, 1);
    final daysDifference = difference(firstDayOfYear).inDays;
    return ((daysDifference + firstDayOfYear.weekday - 1) / 7).ceil();
  }
}
