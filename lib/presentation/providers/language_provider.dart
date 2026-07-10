import "package:easy_localization/easy_localization.dart";
import "package:flutter/widgets.dart";
import "package:hive/hive.dart";

class LanguageProvider extends ChangeNotifier {
  final Box _box = Hive.box("settings");
  Locale locale;
  LanguageProvider(this.locale);

  Future<void> load() async {
    final code = _box.get("lang");
    if (code != null) {
      final parts = (code as String).split("_");
      locale = Locale(parts.first, parts.last);
    }
    notifyListeners();
  }

  Future<void> setLocale(Locale l, BuildContext context) async {
    locale = l;
    await context.setLocale(l);
    _box.put("lang", "${l.languageCode}_${l.countryCode}");
    notifyListeners();
  }
}
