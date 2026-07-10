import 'package:hive/hive.dart';

class ScanHistoryItem {
  final String id;
  final String imagePath;
  final String label;
  final String binColor;
  final double confidence;
  final DateTime scannedAt;
  final String? note;

  ScanHistoryItem({
    required this.id,
    required this.imagePath,
    required this.label,
    required this.binColor,
    required this.confidence,
    required this.scannedAt,
    this.note,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'imagePath': imagePath,
    'label': label,
    'binColor': binColor,
    'confidence': confidence,
    'scannedAt': scannedAt.toIso8601String(),
    'note': note,
  };

  factory ScanHistoryItem.fromJson(Map<String, dynamic> json) {
    return ScanHistoryItem(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: json['imagePath'] ?? '',
      label: json['label'] ?? 'other',
      binColor: json['binColor'] ?? 'gray',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      scannedAt: json['scannedAt'] != null 
          ? DateTime.parse(json['scannedAt']) 
          : DateTime.now(),
      note: json['note'],
    );
  }
}

class HistoryService {
  static final HistoryService _instance = HistoryService._internal();
  factory HistoryService() => _instance;
  HistoryService._internal();

  final Box _box = Hive.box('scan_history');
  List<ScanHistoryItem> _items = [];

  List<ScanHistoryItem> get items => List.unmodifiable(_items);
  int get totalScans => _items.length;

  Future<void> initialize() async {
    final data = _box.get('items');
    if (data != null && data is List) {
      _items = data
          .map((e) => ScanHistoryItem.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      _items.sort((a, b) => b.scannedAt.compareTo(a.scannedAt));
    }
  }

  Future<void> addScan({
    required String imagePath,
    required String label,
    required String binColor,
    required double confidence,
    String? note,
  }) async {
    final item = ScanHistoryItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: imagePath,
      label: label,
      binColor: binColor,
      confidence: confidence,
      scannedAt: DateTime.now(),
      note: note,
    );
    
    _items.insert(0, item);
    
    // Keep only last 100 scans
    if (_items.length > 100) {
      _items = _items.sublist(0, 100);
    }
    
    await _save();
  }

  Future<void> deleteScan(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _save();
  }

  Future<void> clearHistory() async {
    _items.clear();
    await _save();
  }

  List<ScanHistoryItem> getByLabel(String label) {
    return _items.where((item) => item.label == label).toList();
  }

  List<ScanHistoryItem> getToday() {
    final now = DateTime.now();
    return _items.where((item) =>
      item.scannedAt.year == now.year &&
      item.scannedAt.month == now.month &&
      item.scannedAt.day == now.day
    ).toList();
  }

  List<ScanHistoryItem> getThisWeek() {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return _items.where((item) => item.scannedAt.isAfter(weekAgo)).toList();
  }

  Map<String, int> getLabelStats() {
    final stats = <String, int>{};
    for (final item in _items) {
      stats[item.label] = (stats[item.label] ?? 0) + 1;
    }
    return stats;
  }

  Future<void> _save() async {
    await _box.put('items', _items.map((e) => e.toJson()).toList());
  }
}
