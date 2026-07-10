import "dart:io";
import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import "../providers/classifier_provider.dart";
import "../providers/rule_provider.dart";
import "../providers/stats_provider.dart";
import "../widgets/premium_widgets.dart";
import "../../core/config/premium_themes.dart";
import "package:easy_localization/easy_localization.dart";

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with TickerProviderStateMixin {
  CameraController? _controller;
  bool _ready = false;
  bool _isCapturing = false;
  bool _isProcessing = false;
  FlashMode _flashMode = FlashMode.auto;
  late AnimationController _scanAnimationController;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initCamera();
    _scanAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;
      _controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await _controller!.initialize();
      await _controller!.setFlashMode(_flashMode);
      if (mounted) setState(() => _ready = true);
    } catch (e) {
      debugPrint('Camera init error: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _scanAnimationController.dispose();
    super.dispose();
  }

  Future<void> _toggleFlash() async {
    if (_controller == null || !_ready) return;
    
    FlashMode newMode;
    switch (_flashMode) {
      case FlashMode.auto:
        newMode = FlashMode.always;
        break;
      case FlashMode.always:
        newMode = FlashMode.off;
        break;
      case FlashMode.off:
        newMode = FlashMode.auto;
        break;
      default:
        newMode = FlashMode.auto;
    }
    
    try {
      await _controller!.setFlashMode(newMode);
      setState(() => _flashMode = newMode);
    } catch (e) {
      debugPrint('Flash toggle error: $e');
    }
  }

  IconData _getFlashIcon() {
    switch (_flashMode) {
      case FlashMode.auto:
        return Icons.flash_auto;
      case FlashMode.always:
        return Icons.flash_on;
      case FlashMode.off:
        return Icons.flash_off;
      default:
        return Icons.flash_auto;
    }
  }

  Future<void> _pickFromGallery() async {
    if (_isProcessing) return;
    
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      
      if (image == null || !mounted) return;
      
      await _processImage(File(image.path));
    } catch (e) {
      debugPrint('Gallery pick error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('failed_to_load_image'.tr()),
            backgroundColor: Colors.red.shade400,
          ),
        );
      }
    }
  }

  Future<void> _capture() async {
    if (!_ready || _isCapturing || _isProcessing) return;
    setState(() => _isCapturing = true);

    try {
      final file = await _controller!.takePicture();
      if (!mounted) return;
      
      await _processImage(File(file.path));
    } catch (e) {
      debugPrint('Capture error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('capture_failed'.tr()),
            backgroundColor: Colors.red.shade400,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  Future<void> _processImage(File imageFile) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    
    try {
      final classifier = context.read<ClassifierProvider>();
      await classifier.classify(imageFile);
      if (!mounted) return;

      context.read<StatsProvider>().addClassification();
      final label = classifier.lastResult?.label ?? "";
      final confidence = classifier.lastResult?.confidence ?? 0;
      final bin = context.read<RuleProvider>().binFor(label);

      Navigator.pushNamed(context, "/result", arguments: {
        "file": imageFile.path,
        "label": label,
        "bin": bin,
        "confidence": confidence,
      });
    } catch (e) {
      debugPrint('Processing error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('processing_failed'.tr()),
            backgroundColor: Colors.red.shade400,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _openHistory() {
    Navigator.pushNamed(context, '/history');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: !_ready
          ? _buildLoadingState()
          : Stack(
              fit: StackFit.expand,
              children: [
                // Camera Preview
                ClipRRect(
                  borderRadius: BorderRadius.circular(0),
                  child: CameraPreview(_controller!),
                ),

                // Gradient Overlays
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withValues(alpha: 0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                // Scanning Frame
                Center(
                  child: ScanRing(
                    size: 280,
                    color: _isCapturing ? PremiumColors.accent : null,
                  ),
                ),

                // Corner Brackets
                _buildCornerBrackets(),

                // Top Bar
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        PremiumIconButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                          size: 44,
                        ),
                        GoldShimmerText(
                          'scan'.tr().toUpperCase(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        PremiumIconButton(
                          icon: _getFlashIcon(),
                          onTap: _toggleFlash,
                          size: 44,
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 500.ms),

                // Instructions
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.25,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GlassContainer(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Text(
                        'position_item_in_frame'.tr(),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                // Bottom Controls
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _buildBottomControls(),
                ),
              ],
            ),
    );
  }

  Widget _buildLoadingState() {
    return PremiumWavesBackground(
      enableParticles: true,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: context.accent,
              strokeWidth: 4,
            ),
            const SizedBox(height: 24),
            Text(
              'camera_permission'.tr(),
              style: TextStyle(
                color: context.textSecondary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'initializing_camera'.tr(),
              style: TextStyle(
                color: context.accent.withValues(alpha: 0.7),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCornerBrackets() {
    return Center(
      child: SizedBox(
        width: 260,
        height: 260,
        child: Stack(
          children: [
            // Top Left
            Positioned(
              top: 0,
              left: 0,
              child: _CornerBracket(rotation: 0),
            ),
            // Top Right
            Positioned(
              top: 0,
              right: 0,
              child: _CornerBracket(rotation: 90),
            ),
            // Bottom Right
            Positioned(
              bottom: 0,
              right: 0,
              child: _CornerBracket(rotation: 180),
            ),
            // Bottom Left
            Positioned(
              bottom: 0,
              left: 0,
              child: _CornerBracket(rotation: 270),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 48),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withValues(alpha: 0.9),
            Colors.black.withValues(alpha: 0.6),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PremiumIconButton(
                icon: Icons.photo_library,
                onTap: _pickFromGallery,
                size: 52,
              ),
              // Main Capture Button
              GestureDetector(
                onTap: _capture,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: (_isCapturing || _isProcessing)
                          ? [
                              PremiumColors.accent.withValues(alpha: 0.8),
                              PremiumColors.orange,
                            ]
                          : PremiumColors.gradientPrimary,
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: PremiumColors.accent.withValues(alpha: 0.5),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: (_isCapturing || _isProcessing)
                      ? const Padding(
                          padding: EdgeInsets.all(20),
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 36,
                        ),
                ),
              ),
              PremiumIconButton(
                icon: Icons.history,
                onTap: _openHistory,
                size: 52,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'capture'.tr().toUpperCase(),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideY(begin: 0.2, end: 0);
  }
}

class _CornerBracket extends StatelessWidget {
  final double rotation;

  const _CornerBracket({required this.rotation});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation * 3.14159 / 180,
      child: SizedBox(
        width: 40,
        height: 40,
        child: CustomPaint(
          painter: _CornerPainter(),
        ),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = PremiumColors.accent
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.6)
      ..lineTo(0, 0)
      ..lineTo(size.width * 0.6, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
