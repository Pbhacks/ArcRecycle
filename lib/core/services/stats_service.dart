import "package:hive/hive.dart";
import "../../data/models/stats.dart";

class StatsService {
  final Box _box = Hive.box("stats");

  Stats load() {
    final lastScanStr = _box.get("lastScanDate");
    return Stats(
      items: _box.get("items", defaultValue: 0),
      co2: _box.get("co2", defaultValue: 0.0),
      streak: _box.get("streak", defaultValue: 0),
      points: _box.get("points", defaultValue: 0),
      level: _box.get("level", defaultValue: 1),
      xp: _box.get("xp", defaultValue: 0),
      dailyItems: _box.get("dailyItems", defaultValue: 0),
      maxStreak: _box.get("maxStreak", defaultValue: 0),
      totalScans: _box.get("totalScans", defaultValue: 0),
      lastScanDate: lastScanStr != null ? DateTime.tryParse(lastScanStr) : null,
    );
  }

  void save(Stats stats) {
    _box.putAll({
      "items": stats.items,
      "co2": stats.co2,
      "streak": stats.streak,
      "points": stats.points,
      "level": stats.level,
      "xp": stats.xp,
      "dailyItems": stats.dailyItems,
      "maxStreak": stats.maxStreak,
      "totalScans": stats.totalScans,
      "lastScanDate": stats.lastScanDate?.toIso8601String(),
    });
  }

  Stats addItem({required double co2Delta, int pointsDelta = 10}) {
    final s = load();
    final items = s.items + 1;
    final co2 = s.co2 + co2Delta;
    final points = s.points + pointsDelta;
    final level = 1 + (points ~/ 200);
    final streak = s.streak + 1;
    _box.putAll({
      "items": items,
      "co2": co2,
      "points": points,
      "level": level,
      "streak": streak,
    });
    return load();
  }
}
