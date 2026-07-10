class Stats {
  final int items;
  final double co2;
  final int streak;
  final int points;
  final int level;
  final int xp;
  final int dailyItems;
  final int maxStreak;
  final int totalScans;
  final DateTime? lastScanDate;
  
  Stats({
    required this.items,
    required this.co2,
    required this.streak,
    required this.points,
    required this.level,
    this.xp = 0,
    this.dailyItems = 0,
    this.maxStreak = 0,
    this.totalScans = 0,
    this.lastScanDate,
  });
  
  /// XP required for next level (increases exponentially)
  int get xpToNextLevel => (100 * (1.5 * level)).round();
  
  /// Progress to next level as percentage (0.0 to 1.0)
  double get levelProgress => xp / xpToNextLevel;
  
  /// Rank title based on level
  String get rankTitle {
    if (level >= 50) return 'Eco Legend';
    if (level >= 40) return 'Planet Guardian';
    if (level >= 30) return 'Green Master';
    if (level >= 25) return 'Sustainability Expert';
    if (level >= 20) return 'Eco Champion';
    if (level >= 15) return 'Recycling Pro';
    if (level >= 10) return 'Green Warrior';
    if (level >= 7) return 'Eco Enthusiast';
    if (level >= 5) return 'Recycling Rookie';
    if (level >= 3) return 'Green Beginner';
    return 'Eco Novice';
  }
  
  /// Estimated trees equivalent to CO2 saved (1 tree ~ 21kg CO2/year)
  double get treesEquivalent => co2 / 21;
  
  /// Copy with new values
  Stats copyWith({
    int? items,
    double? co2,
    int? streak,
    int? points,
    int? level,
    int? xp,
    int? dailyItems,
    int? maxStreak,
    int? totalScans,
    DateTime? lastScanDate,
  }) {
    return Stats(
      items: items ?? this.items,
      co2: co2 ?? this.co2,
      streak: streak ?? this.streak,
      points: points ?? this.points,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      dailyItems: dailyItems ?? this.dailyItems,
      maxStreak: maxStreak ?? this.maxStreak,
      totalScans: totalScans ?? this.totalScans,
      lastScanDate: lastScanDate ?? this.lastScanDate,
    );
  }
  
  /// Convert to JSON for storage
  Map<String, dynamic> toJson() => {
    'items': items,
    'co2': co2,
    'streak': streak,
    'points': points,
    'level': level,
    'xp': xp,
    'dailyItems': dailyItems,
    'maxStreak': maxStreak,
    'totalScans': totalScans,
    'lastScanDate': lastScanDate?.toIso8601String(),
  };
  
  /// Create from JSON
  factory Stats.fromJson(Map<String, dynamic> json) => Stats(
    items: json['items'] ?? 0,
    co2: (json['co2'] ?? 0).toDouble(),
    streak: json['streak'] ?? 0,
    points: json['points'] ?? 0,
    level: json['level'] ?? 1,
    xp: json['xp'] ?? 0,
    dailyItems: json['dailyItems'] ?? 0,
    maxStreak: json['maxStreak'] ?? 0,
    totalScans: json['totalScans'] ?? 0,
    lastScanDate: json['lastScanDate'] != null 
        ? DateTime.tryParse(json['lastScanDate']) 
        : null,
  );
  
  /// Default empty stats
  factory Stats.empty() => Stats(
    items: 0,
    co2: 0,
    streak: 0,
    points: 0,
    level: 1,
    xp: 0,
    dailyItems: 0,
    maxStreak: 0,
    totalScans: 0,
  );
}
