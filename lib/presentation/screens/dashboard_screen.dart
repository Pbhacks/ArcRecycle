import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/stats_provider.dart';
import '../widgets/premium_widgets.dart';
import '../../core/config/premium_themes.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsProvider>().stats;

    return Scaffold(
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  
                  // Top Bar - Location & Settings
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Location Selector
                      GlassContainer(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.location_on, 
                              color: PremiumColors.accent, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'your_city'.tr(),
                              style: TextStyle(
                                color: context.textPrimaryWithOpacity(0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(Icons.keyboard_arrow_down,
                              color: context.textPrimaryWithOpacity(0.7), size: 20),
                          ],
                        ),
                      ),
                      // Settings & Profile
                      Row(
                        children: [
                          _IconCircleButton(
                            icon: Icons.notifications_none,
                            onTap: () {},
                          ),
                          const SizedBox(width: 10),
                          _IconCircleButton(
                            icon: Icons.settings,
                            onTap: () => Navigator.pushNamed(context, '/settings'),
                          ),
                        ],
                      ),
                    ],
                  ).animate().fadeIn(duration: 500.ms),
                  
                  const SizedBox(height: 32),
                  
                  // Hero Section
                  Text(
                    'uncover_the'.tr(),
                    style: TextStyle(
                      color: context.textPrimaryWithOpacity(0.85),
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                      height: 1.2,
                    ),
                  ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: context.isDark ? PremiumColors.gradientPrimary : [PremiumColors.blue, PremiumColors.crystalBlue],
                    ).createShader(bounds),
                    child: Text(
                      'eco_champion'.tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'Level ${stats.level} ${stats.rankTitle}',
                        style: TextStyle(
                          color: context.textSecondary,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('', style: TextStyle(fontSize: 16)),
                    ],
                  ).animate().fadeIn(delay: 300.ms),
                  
                  const SizedBox(height: 24),
                  
                  // Main Action Button
                  GradientButton(
                    label: 'scan'.tr(),
                    icon: Icons.qr_code_scanner,
                    onTap: () => Navigator.pushNamed(context, '/camera'),
                  ).animate().fadeIn(delay: 400.ms).scale(begin: const Offset(0.95, 0.95)),
                  
                  const SizedBox(height: 28),
                  
                  // Stats Row
                  _buildStatsRow(stats).animate().fadeIn(delay: 500.ms),
                  
                  const SizedBox(height: 28),
                  
                  // Feature Cards Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'quick_actions'.tr(),
                        style: TextStyle(
                          color: context.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(Icons.arrow_forward,
                        color: context.textTertiary, size: 20),
                    ],
                  ).animate().fadeIn(delay: 600.ms),
                  
                  const SizedBox(height: 16),
                  
                  // Feature Cards
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      clipBehavior: Clip.none,
                      children: [
                        _FeatureCard(
                          title: 'ai_scan'.tr(),
                          subtitle: 'identify_waste'.tr(),
                          icon: Icons.camera_alt,
                          gradient: PremiumColors.gradientPrimary,
                          onTap: () => Navigator.pushNamed(context, '/camera'),
                        ),
                        const SizedBox(width: 14),
                        _FeatureCard(
                          title: 'achievements'.tr(),
                          subtitle: '${context.read<StatsProvider>().achievements.where((a) => a.unlocked).length} ${'unlocked'.tr()}',
                          icon: Icons.emoji_events,
                          gradient: PremiumColors.gradientOrange,
                          onTap: () => Navigator.pushNamed(context, '/achievements'),
                        ),
                        const SizedBox(width: 14),
                        _FeatureCard(
                          title: 'rules'.tr(),
                          subtitle: 'local_guidelines'.tr(),
                          icon: Icons.rule,
                          gradient: PremiumColors.gradientPurple,
                          onTap: () => Navigator.pushNamed(context, '/rules'),
                        ),
                        const SizedBox(width: 14),
                        _FeatureCard(
                          title: 'daily_challenges'.tr(),
                          subtitle: 'earn_bonus_xp'.tr(),
                          icon: Icons.flag,
                          gradient: const [Color(0xFF00C853), Color(0xFF1DE9B6)],
                          onTap: () => Navigator.pushNamed(context, '/challenges'),
                        ),
                        const SizedBox(width: 14),
                        _FeatureCard(
                          title: 'leaderboard'.tr(),
                          subtitle: 'top_recyclers'.tr(),
                          icon: Icons.leaderboard,
                          gradient: const [Color(0xFFFFD700), Color(0xFFFFA000)],
                          onTap: () => Navigator.pushNamed(context, '/leaderboard'),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 700.ms),
                  
                  const SizedBox(height: 28),
                  
                  // Progress Section
                  GlassContainer(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: PremiumColors.gradientPrimary,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.trending_up, 
                                color: Colors.white, size: 22),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'your_progress'.tr(),
                                    style: TextStyle(
                                      color: context.textPrimaryWithOpacity(0.8),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${stats.xp} / ${stats.xpToNextLevel} XP to Level ${stats.level + 1}',
                                    style: TextStyle(
                                      color: context.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            LevelBadge(level: stats.level, size: 44),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Progress Bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: stats.xpToNextLevel > 0 
                              ? (stats.xp / stats.xpToNextLevel).clamp(0.0, 1.0) 
                              : 0,
                            minHeight: 10,
                            backgroundColor: context.textPrimary.withAlpha(20),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              context.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 800.ms),
                  
                  const SizedBox(height: 28),
                  
                  // Daily Tip
                  _DailyTip().animate().fadeIn(delay: 900.ms),
                  
                  const SizedBox(height: 100), // Bottom padding for nav bar
                ],
              ),
            ),
          ),
        ),
      ),
      // Bottom Navigation
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildStatsRow(dynamic stats) {
    return Row(
      children: [
        Expanded(
          child: _StatChip(
            icon: Icons.recycling,
            value: '${stats.items}',
            label: 'items'.tr(),
            color: PremiumColors.accent,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatChip(
            icon: Icons.local_fire_department,
            value: '${stats.streak}',
            label: 'streak'.tr(),
            color: PremiumColors.orange,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatChip(
            icon: Icons.eco,
            value: '${stats.co2.toStringAsFixed(1)}',
            label: 'co2_kg'.tr(),
            color: Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.surfaceSecondary,
        border: Border(
          top: BorderSide(color: context.textPrimary.withAlpha(10)),
        ),
      ),
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home, label: 'home'.tr(), isActive: true, onTap: () {}),
          _NavItem(icon: Icons.search, label: 'scan'.tr(), onTap: () => Navigator.pushNamed(context, '/camera')),
          _NavItem(icon: Icons.emoji_events, label: 'rewards'.tr(), onTap: () => Navigator.pushNamed(context, '/achievements')),
          _NavItem(icon: Icons.person_outline, label: 'profile'.tr(), onTap: () => Navigator.pushNamed(context, '/settings')),
        ],
      ),
    );
  }
}

// ============================================================================
// HELPER WIDGETS
// ============================================================================

class _IconCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconCircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.textPrimary.withAlpha(15),
          shape: BoxShape.circle,
          border: Border.all(color: context.textPrimary.withAlpha(20)),
        ),
        child: Icon(icon, color: context.textPrimaryWithOpacity(0.8), size: 22),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: context.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              gradient.first.withAlpha(40),
              gradient.last.withAlpha(20),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: gradient.first.withAlpha(60)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const Spacer(),
            Text(
              title,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                color: context.textSecondary,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.isActive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? context.accent : context.textSecondary,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? context.accent : context.textSecondary,
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyTip extends StatelessWidget {
  final List<String> _tips = const [
    "Rinse containers before recycling to avoid contamination.",
    "Flatten cardboard boxes to save space in recycling bins.",
    "Check the recycling symbol - not all plastics are recyclable.",
    "Glass can be recycled infinitely without losing quality.",
    "Aluminum cans are the most valuable recyclable material.",
  ];

  @override
  Widget build(BuildContext context) {
    final tipIndex = DateTime.now().day % _tips.length;
    
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: PremiumColors.gradientOrange,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.lightbulb, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: PremiumColors.gradientOrange,
                  ).createShader(bounds),
                  child: const Text(
                    'PRO TIP',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _tips[tipIndex],
                  style: TextStyle(
                    color: context.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
