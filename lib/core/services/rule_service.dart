import "dart:convert";
import "package:flutter/services.dart";
import "package:hive/hive.dart";

class RuleService {
  final Box _box = Hive.box("rules");

  Future<void> preload() async {
    // Always reload to get updated rules structure
    final data = await rootBundle.loadString("assets/rules/rules.json");
    final map = jsonDecode(data);
    await _box.put("rules", map);
  }

  String getBinType(String wasteLabel, String country, String city) {
    final rules = _box.get("rules", defaultValue: {}) as Map;
    final countryMap = rules[country] ?? {};
    final citiesMap = countryMap["cities"] ?? {};
    final cityMap = citiesMap[city] ?? {};
    
    // New structure: material -> {bin, action, details}
    final materialData = cityMap[wasteLabel] ?? cityMap["other"];
    if (materialData is Map) {
      return materialData["action"]?.toString() ?? "landfill";
    }
    // Fallback for old structure
    return materialData?.toString() ?? "landfill";
  }

  Map<String, dynamic> getRules(String country, String city) {
    final rules = _box.get("rules", defaultValue: {}) as Map;
    final countryMap = rules[country] ?? {};
    final citiesMap = countryMap["cities"] ?? countryMap;
    final cityMap = citiesMap[city] ?? {};
    return Map<String, dynamic>.from(cityMap);
  }
  
  Map<String, dynamic>? getCountryReference(String country) {
    final rules = _box.get("rules", defaultValue: {}) as Map;
    final countryMap = rules[country] ?? {};
    final ref = countryMap["reference"];
    if (ref is Map) {
      return Map<String, dynamic>.from(ref);
    }
    return null;
  }
  
  List<String> getGeneralRules(String country) {
    final rules = _box.get("rules", defaultValue: {}) as Map;
    final countryMap = rules[country] ?? {};
    final generalRules = countryMap["generalRules"];
    if (generalRules is List) {
      return generalRules.map((e) => e.toString()).toList();
    }
    return [];
  }
  
  String? getLocalReference(String country, String city) {
    final rules = _box.get("rules", defaultValue: {}) as Map;
    final countryMap = rules[country] ?? {};
    final citiesMap = countryMap["cities"] ?? {};
    final cityMap = citiesMap[city] ?? {};
    return cityMap["localRef"]?.toString();
  }
}
