import "dart:io";
import "package:flutter/material.dart";
import "../../core/services/model_service.dart";
import "../../data/models/classification_result.dart";

class ClassifierProvider extends ChangeNotifier {
  final ModelService _service = ModelService();
  ClassificationResult? lastResult;
  bool loading = false;

  Future<void> classify(File file) async {
    loading = true;
    notifyListeners();
    lastResult = await _service.classify(file);
    loading = false;
    notifyListeners();
  }
}
