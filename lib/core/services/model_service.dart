import "dart:io";
import "dart:math";
import "package:flutter/services.dart";
import "package:image/image.dart" as img;
import "package:tflite_flutter/tflite_flutter.dart";
import "package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart";
import "../../data/models/classification_result.dart";

class ModelService {
  Interpreter? _interpreter;
  List<String> labels = [];
  late bool _usesQuant;
  ImageLabeler? _mlKitLabeler;
  bool _mlKitInitialized = false;

  // Material keywords mapping for waste classification
  static const Map<String, List<String>> _materialKeywords = {
    'plastic': [
      'plastic', 'bottle', 'container', 'packaging', 'toy', 'pen', 'straw',
      'cup', 'lid', 'bag', 'wrapper', 'polymer', 'tupperware', 'speaker',
      'electronic', 'device', 'phone', 'earphone', 'headphone', 'cable',
      'remote', 'controller', 'mouse', 'keyboard'
    ],
    'paper': [
      'paper', 'cardboard', 'newspaper', 'magazine', 'book', 'envelope',
      'document', 'receipt', 'tissue', 'napkin', 'carton', 'box', 'notebook'
    ],
    'glass': [
      'glass', 'bottle', 'jar', 'mirror', 'window', 'vase', 'cup', 'wine',
      'beer', 'drinking glass', 'crystal'
    ],
    'metal': [
      'metal', 'can', 'aluminum', 'tin', 'steel', 'iron', 'copper', 'foil',
      'screw', 'nail', 'wire', 'coin', 'key', 'utensil', 'cutlery', 'pan',
      'pot', 'silverware'
    ],
    'organic': [
      'food', 'fruit', 'vegetable', 'plant', 'leaf', 'wood', 'flower',
      'grass', 'tree', 'banana', 'apple', 'orange', 'meat', 'bread',
      'coffee', 'tea', 'egg', 'nut', 'seed', 'compost'
    ],
    'ewaste': [
      'electronic', 'battery', 'phone', 'computer', 'laptop', 'tablet',
      'charger', 'cable', 'mouse', 'keyboard', 'monitor', 'screen', 'tv',
      'television', 'speaker', 'headphone', 'earphone', 'circuit', 'chip',
      'motherboard', 'component', 'device', 'gadget', 'appliance'
    ],
    'hazardous': [
      'battery', 'chemical', 'paint', 'oil', 'medicine', 'pharmaceutical',
      'pesticide', 'cleaner', 'aerosol', 'fluorescent', 'bulb', 'thermometer',
      'toxic', 'poison'
    ],
  };

  Future<void> load() async {
    if (labels.isEmpty) {
      labels = await _loadLabels();
    }
    
    // Initialize ML Kit labeler
    if (!_mlKitInitialized) {
      try {
        _mlKitLabeler = ImageLabeler(
          options: ImageLabelerOptions(confidenceThreshold: 0.5),
        );
        _mlKitInitialized = true;
      } catch (e) {
        _mlKitInitialized = false;
      }
    }
    
    if (_interpreter != null) return;
    try {
      _interpreter = await Interpreter.fromAsset("model/waste_model.tflite");
      _usesQuant = _interpreter!.getInputTensor(0).type == TfLiteType.kTfLiteUInt8;
    } catch (_) {
      _interpreter = null;
      _usesQuant = false;
    }
  }

  Future<List<String>> _loadLabels() async {
    try {
      final content = await rootBundle.loadString("assets/model/labels.txt");
      return content.split("\n").where((e) => e.trim().isNotEmpty).toList();
    } catch (_) {
      return ["plastic", "paper", "glass", "organic", "metal", "ewaste", "hazardous", "other"];
    }
  }

  Future<ClassificationResult> classify(File file) async {
    await load();
    
    // Try ML Kit first for better accuracy
    final mlKitResult = await _classifyWithMLKit(file);
    if (mlKitResult != null && mlKitResult.confidence >= 0.6) {
      return mlKitResult;
    }
    
    // Fall back to TFLite model
    final tfliteResult = await _classifyWithTFLite(file);
    if (tfliteResult != null && tfliteResult.confidence >= 0.5) {
      return tfliteResult;
    }
    
    // If ML Kit had a result, use it even with lower confidence
    if (mlKitResult != null) {
      return mlKitResult;
    }
    
    // If TFLite had a result, use it
    if (tfliteResult != null) {
      return tfliteResult;
    }
    
    // Last resort: return unknown with low confidence (NOT random)
    return ClassificationResult("other", 0.3);
  }

  Future<ClassificationResult?> _classifyWithMLKit(File file) async {
    if (_mlKitLabeler == null) return null;
    
    try {
      final inputImage = InputImage.fromFile(file);
      final labels = await _mlKitLabeler!.processImage(inputImage);
      
      if (labels.isEmpty) return null;
      
      // Map detected labels to waste categories
      final categoryScores = <String, double>{};
      
      for (final label in labels) {
        final labelText = label.label.toLowerCase();
        final confidence = label.confidence;
        
        for (final entry in _materialKeywords.entries) {
          for (final keyword in entry.value) {
            if (labelText.contains(keyword) || keyword.contains(labelText)) {
              final currentScore = categoryScores[entry.key] ?? 0;
              categoryScores[entry.key] = max(currentScore, confidence);
            }
          }
        }
      }
      
      if (categoryScores.isEmpty) return null;
      
      // Find the highest scoring category
      String bestCategory = "other";
      double bestScore = 0;
      
      for (final entry in categoryScores.entries) {
        if (entry.value > bestScore) {
          bestScore = entry.value;
          bestCategory = entry.key;
        }
      }
      
      return ClassificationResult(bestCategory, bestScore);
    } catch (e) {
      return null;
    }
  }

  Future<ClassificationResult?> _classifyWithTFLite(File file) async {
    if (_interpreter == null) return null;
    
    try {
      final raw = await file.readAsBytes();
      final decoded = img.decodeImage(raw);
      if (decoded == null) return null;
      
      final int inputSize = _interpreter!.getInputTensor(0).shape[1];
      final square = _centerCrop(decoded);
      final resized = img.copyResize(square, width: inputSize, height: inputSize);
      final input = _usesQuant ? _toUint8(resized) : _toFloat32(resized);
      final output = List.filled(labels.length, 0.0).reshape([1, labels.length]);
      
      _interpreter!.run(input, output);
      
      double maxScore = -1;
      int maxIndex = 0;
      for (int i = 0; i < labels.length; i++) {
        final score = output[0][i] is double ? output[0][i] : (output[0][i] as num).toDouble();
        if (score > maxScore) {
          maxScore = score;
          maxIndex = i;
        }
      }
      
      return ClassificationResult(labels[maxIndex], maxScore);
    } catch (e) {
      return null;
    }
  }

  img.Image _centerCrop(img.Image src) {
    final side = min(src.width, src.height);
    final x = (src.width - side) ~/ 2;
    final y = (src.height - side) ~/ 2;
    return img.copyCrop(src, x: x, y: y, width: side, height: side);
  }

  List<List<List<List<int>>>> _toUint8(img.Image image) {
    return [
      List.generate(
        image.height,
        (y) => List.generate(
          image.width,
          (x) {
            final p = image.getPixel(x, y);
            return [p.r.toInt(), p.g.toInt(), p.b.toInt()];
          },
        ),
      ),
    ];
  }

  List<List<List<List<double>>>> _toFloat32(img.Image image) {
    const mean = 127.5;
    const std = 127.5;
    return [
      List.generate(
        image.height,
        (y) => List.generate(
          image.width,
          (x) {
            final p = image.getPixel(x, y);
            return [
              (p.r - mean) / std,
              (p.g - mean) / std,
              (p.b - mean) / std,
            ];
          },
        ),
      ),
    ];
  }

  Future<void> dispose() async {
    _interpreter?.close();
    await _mlKitLabeler?.close();
  }
}
