import "package:hive_flutter/hive_flutter.dart";

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox("settings");
    await Hive.openBox("rules");
    await Hive.openBox("stats");
    await Hive.openBox("user_profile");
    await Hive.openBox("scan_history");
    await Hive.openBox("notifications");
  }
}
