import "package:flutter/material.dart";
import "package:hive/hive.dart";
import "../../core/config/premium_themes.dart";

class ThemeProvider extends ChangeNotifier {
  final Box _box = Hive.box("settings");
  AppTheme _currentTheme = AppTheme.midnight;
  
  AppTheme get themeType => _currentTheme;
  AppTheme get appTheme => _currentTheme;
  ThemeData get currentTheme => _currentTheme.themeData;
  List<AppTheme> get availableThemes => AppTheme.values;

  Future<void> load() async {
    final savedTheme = _box.get("theme", defaultValue: "midnight");
    _currentTheme = AppTheme.values.firstWhere(
      (t) => t.name == savedTheme,
      orElse: () => AppTheme.midnight,
    );
    notifyListeners();
  }

  void switchTheme(bool dark) {
    _currentTheme = dark ? AppTheme.midnight : AppTheme.crystalFall;
    _box.put("theme", _currentTheme.name);
    notifyListeners();
  }

  void setTheme(AppTheme theme) {
    _currentTheme = theme;
    _box.put("theme", theme.name);
    notifyListeners();
  }
}
