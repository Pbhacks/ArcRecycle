import "package:flutter/material.dart";
import "package:flutter_animate/flutter_animate.dart";
import "package:hive/hive.dart";
import "../widgets/premium_widgets.dart";
import "../../core/config/premium_themes.dart";

// ============================================================================
// TUTORIAL DATA MODEL
// ============================================================================

class TutorialStep {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final String? imagePath;
  final Color? accentColor;
  final List<String> tips;

  const TutorialStep({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.imagePath,
    this.accentColor,
    this.tips = const [],
  });
}

// ============================================================================
// TUTORIAL STEPS DATA
// ============================================================================

const List<TutorialStep> tutorialSteps = [
  TutorialStep(
    id: "welcome",
    title: "Welcome to BinGold",
    description: "Transform your recycling habits into rewarding achievements. Let's make sustainability fun!",
    icon: Icons.eco,
    accentColor: PremiumColors.gold500,
    tips: [
      "AI-powered waste classification",
      "70+ languages supported",
      "Earn XP and level up",
    ],
  ),
  TutorialStep(
    id: "scan",
    title: "Scan & Classify",
    description: "Point your camera at any waste item. Our AI will identify it and tell you exactly which bin to use.",
    icon: Icons.camera_alt,
    accentColor: PremiumColors.ruby,
    tips: [
      "Works offline - no internet needed",
      "Instant classification results",
      "Local recycling rules included",
    ],
  ),
  TutorialStep(
    id: "rules",
    title: "Local Rules",
    description: "Recycling rules vary by city. Select your location to get accurate sorting instructions.",
    icon: Icons.location_city,
    accentColor: PremiumColors.crimson,
    tips: [
      "Country & city specific rules",
      "Updated waste categories",
      "Clear bin type indicators",
    ],
  ),
  TutorialStep(
    id: "gamification",
    title: "Level Up!",
    description: "Every item you sort earns XP. Complete challenges, maintain streaks, and unlock achievements!",
    icon: Icons.emoji_events,
    accentColor: PremiumColors.goldShimmer,
    tips: [
      "Daily & weekly challenges",
      "Unlock exclusive badges",
      "Track your CO₂ impact",
    ],
  ),
  TutorialStep(
    id: "ready",
    title: "You're Ready!",
    description: "Start your sustainable journey now. Every item sorted makes a difference! 🌍",
    icon: Icons.rocket_launch,
    accentColor: PremiumColors.gold500,
    tips: [],
  ),
];

// ============================================================================
// TUTORIAL SCREEN
// ============================================================================

class TutorialScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  final bool showSkip;

  const TutorialScreen({
    super.key,
    this.onComplete,
    this.showSkip = true,
  });

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < tutorialSteps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeTutorial();
    }
  }

  void _completeTutorial() {
    Hive.box("settings").put("tutorial_completed", true);
    widget.onComplete?.call();
    Navigator.pushReplacementNamed(context, "/dashboard");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumWavesBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Skip button
              if (widget.showSkip)
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextButton(
                      onPressed: _completeTutorial,
                      child: const Text(
                        "SKIP",
                        style: TextStyle(
                          color: Colors.white54,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              // Page content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemCount: tutorialSteps.length,
                  itemBuilder: (context, index) {
                    return _TutorialPage(
                      step: tutorialSteps[index],
                      isActive: _currentPage == index,
                    );
                  },
                ),
              ),
              // Page indicators
              _PageIndicators(
                count: tutorialSteps.length,
                current: _currentPage,
              ),
              const SizedBox(height: 24),
              // Navigation buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: GradientButton(
                  label: _currentPage == tutorialSteps.length - 1 ? "Get Started" : "Next",
                  onTap: _nextPage,
                  icon: _currentPage == tutorialSteps.length - 1 ? Icons.rocket_launch : Icons.arrow_forward,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// TUTORIAL PAGE
// ============================================================================

class _TutorialPage extends StatelessWidget {
  final TutorialStep step;
  final bool isActive;

  const _TutorialPage({
    required this.step,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final color = step.accentColor ?? PremiumColors.gold500;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with glow
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color.withOpacity(0.3),
                  color.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Icon(
              step.icon,
              size: 70,
              color: color,
            ),
          )
              .animate(target: isActive ? 1 : 0)
              .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 400.ms)
              .fadeIn(duration: 400.ms),
          const SizedBox(height: 48),
          // Title
          GoldShimmerText(
            step.title,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
          ).animate(target: isActive ? 1 : 0).fadeIn(delay: 200.ms, duration: 400.ms),
          const SizedBox(height: 16),
          // Description
          Text(
            step.description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white70,
                  height: 1.6,
                ),
          ).animate(target: isActive ? 1 : 0).fadeIn(delay: 300.ms, duration: 400.ms),
          const SizedBox(height: 32),
          // Tips
          if (step.tips.isNotEmpty)
            ...step.tips.asMap().entries.map((entry) {
              final index = entry.key;
              final tip = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withOpacity(0.2),
                        border: Border.all(color: color.withOpacity(0.5)),
                      ),
                      child: Icon(Icons.check, size: 14, color: color),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      tip,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              )
                  .animate(target: isActive ? 1 : 0)
                  .fadeIn(delay: Duration(milliseconds: 400 + index * 100), duration: 300.ms)
                  .slideX(begin: 0.2, end: 0);
            }).toList(),
        ],
      ),
    );
  }
}

// ============================================================================
// PAGE INDICATORS
// ============================================================================

class _PageIndicators extends StatelessWidget {
  final int count;
  final int current;

  const _PageIndicators({
    required this.count,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 32 : 10,
          height: 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: isActive ? PremiumColors.gold500 : Colors.white24,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: PremiumColors.gold500.withOpacity(0.5),
                      blurRadius: 8,
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}

// ============================================================================
// FEATURE SPOTLIGHT OVERLAY
// ============================================================================

class FeatureSpotlight extends StatelessWidget {
  final String title;
  final String description;
  final GlobalKey targetKey;
  final VoidCallback onDismiss;
  final VoidCallback? onNext;

  const FeatureSpotlight({
    super.key,
    required this.title,
    required this.description,
    required this.targetKey,
    required this.onDismiss,
    this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final RenderBox? renderBox = targetKey.currentContext?.findRenderObject() as RenderBox?;
    final position = renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    final size = renderBox?.size ?? Size.zero;

    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Darkened background with spotlight hole
          GestureDetector(
            onTap: onDismiss,
            child: CustomPaint(
              size: MediaQuery.of(context).size,
              painter: _SpotlightPainter(
                spotlightRect: Rect.fromLTWH(
                  position.dx - 8,
                  position.dy - 8,
                  size.width + 16,
                  size.height + 16,
                ),
              ),
            ),
          ),
          // Tooltip
          Positioned(
            left: 24,
            right: 24,
            top: position.dy + size.height + 20,
            child: GlassContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: PremiumColors.gold500,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: onDismiss,
                        child: const Text("GOT IT"),
                      ),
                      if (onNext != null) ...[
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: onNext,
                          child: const Text("NEXT"),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0),
          ),
        ],
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  final Rect spotlightRect;

  _SpotlightPainter({required this.spotlightRect});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withOpacity(0.8);
    
    // Draw full screen
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Cut out spotlight area
    final clearPaint = Paint()
      ..blendMode = BlendMode.clear
      ..style = PaintingStyle.fill;
    
    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), Paint());
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(spotlightRect, const Radius.circular(12)),
      clearPaint,
    );
    canvas.restore();

    // Draw spotlight border glow
    final glowPaint = Paint()
      ..color = PremiumColors.gold500
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(spotlightRect, const Radius.circular(12)),
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SpotlightPainter oldDelegate) =>
      oldDelegate.spotlightRect != spotlightRect;
}

// ============================================================================
// TIPS TOOLTIP
// ============================================================================

class ProTip extends StatelessWidget {
  final String tip;
  final IconData icon;
  final VoidCallback? onDismiss;

  const ProTip({
    super.key,
    required this.tip,
    this.icon = Icons.lightbulb,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      borderGradient: [
        PremiumColors.goldShimmer.withOpacity(0.4),
        PremiumColors.gold500.withOpacity(0.1),
      ],
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: PremiumColors.gold500.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: PremiumColors.gold500, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "PRO TIP",
                  style: TextStyle(
                    color: PremiumColors.gold500,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (onDismiss != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              color: Colors.white38,
              onPressed: onDismiss,
            ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0);
  }
}
