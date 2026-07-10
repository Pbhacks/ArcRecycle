import "package:flutter/material.dart";
import "../../core/services/rule_service.dart";

class RuleProvider extends ChangeNotifier {
  final RuleService _service = RuleService();
  static const Map<String, List<String>> _cities = {
    "US": ["New York", "San Francisco", "Los Angeles", "Chicago"],
    "GB": ["London", "Manchester", "Birmingham"],
    "IN": ["Delhi", "Mumbai", "Bangalore", "Chennai"],
    "JP": ["Tokyo", "Osaka", "Kyoto", "Yokohama"],
    "DE": ["Berlin", "Munich", "Hamburg", "Frankfurt"],
    "FR": ["Paris", "Lyon", "Marseille"],
    "AU": ["Sydney", "Melbourne", "Brisbane"],
    "CA": ["Toronto", "Vancouver", "Montreal"],
    "KR": ["Seoul", "Busan"],
    "CN": ["Beijing", "Shanghai"],
    "BR": ["Sao Paulo", "Rio de Janeiro"],
    "SG": ["Singapore"],
    "AE": ["Dubai", "Abu Dhabi"],
  };
  String country = "US";
  String city = "New York";

  Future<void> bootstrap() async {
    await _service.preload();
    notifyListeners();
  }

  List<String> citiesFor(String c) => _cities[c] ?? const [];

  void setCountry(String c) {
    country = c;
    final available = citiesFor(c);
    city = available.isNotEmpty ? available.first : "";
    notifyListeners();
  }

  void setCity(String ci) {
    city = ci;
    notifyListeners();
  }

  String binFor(String label) => _service.getBinType(label, country, city);

  Map<String, dynamic> get currentRules => _service.getRules(country, city);
  
  Map<String, dynamic>? get countryReference => _service.getCountryReference(country);
  
  List<String> get generalRules => _service.getGeneralRules(country);
  
  String? get localReference => _service.getLocalReference(country, city);
}
