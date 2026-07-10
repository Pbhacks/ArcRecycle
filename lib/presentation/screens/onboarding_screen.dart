import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/premium_widgets.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../core/config/premium_themes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..forward();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(flex: 2),
                // Animated Logo
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            PremiumColors.accent.withValues(alpha: 0.3 + _pulseController.value * 0.2),
                            PremiumColors.obsidian.withValues(alpha: 0.1),
                          ],
                        ),
                        border: Border.all(
                          color: PremiumColors.accent.withValues(alpha: 0.5),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: PremiumColors.accent.withValues(alpha: 0.3 + _pulseController.value * 0.2),
                            blurRadius: 30 + _pulseController.value * 20,
                            spreadRadius: 5 + _pulseController.value * 5,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.recycling,
                        size: 80,
                        color: PremiumColors.accent,
                      ),
                    );
                  },
                ).animate().scale(
                  duration: 800.ms,
                  curve: Curves.elasticOut,
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                ),
                const SizedBox(height: 40),
                // App Name
                GoldShimmerText(
                  'BinGold',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                const SizedBox(height: 8),
                Text(
                  'SMART RECYCLING',
                  style: TextStyle(
                    color: PremiumColors.accent.withValues(alpha: 0.7),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 6,
                  ),
                ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
                const SizedBox(height: 32),
                // Tagline
                GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Text(
                    'onboarding_title'.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                      height: 1.4,
                    ),
                  ),
                ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideY(begin: 0.2, end: 0),
                const SizedBox(height: 12),
                Text(
                  'onboarding_sub'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 14,
                  ),
                ).animate().fadeIn(delay: 1000.ms, duration: 600.ms),
                const Spacer(flex: 3),
                // Features Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _FeatureChip(icon: Icons.camera_alt, label: 'AI Scan'),
                    _FeatureChip(icon: Icons.emoji_events, label: 'Rewards'),
                    _FeatureChip(icon: Icons.eco, label: 'Eco Impact'),
                  ],
                ).animate().fadeIn(delay: 1200.ms, duration: 600.ms),
                const SizedBox(height: 32),
                // Start Button
                GradientButton(
                  label: 'start'.tr(),
                  onTap: () => Navigator.pushReplacementNamed(context, '/tutorial'),
                  icon: Icons.arrow_forward,
                  gradientColors: PremiumColors.gradientPrimary,
                ).animate().fadeIn(delay: 1400.ms, duration: 600.ms).slideY(begin: 0.2, end: 0),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
                  child: Text(
                    'Skip to Dashboard',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 14,
                    ),
                  ),
                ).animate().fadeIn(delay: 1600.ms, duration: 600.ms),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: PremiumColors.accent.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(
              color: PremiumColors.accent.withValues(alpha: 0.3),
            ),
          ),
          child: Icon(
            icon,
            color: PremiumColors.accent,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
