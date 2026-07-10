import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:easy_localization/easy_localization.dart";
import 'package:flutter_animate/flutter_animate.dart';
import "../providers/stats_provider.dart";
import "../widgets/premium_widgets.dart";
import "../../core/config/premium_themes.dart";

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsProvider>().stats;
    final achievements = context.watch<StatsProvider>().achievements;
    final unlockedCount = achievements.where((a) => a.unlocked).length;

    return Scaffold(
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: Column(
            children: [
              // Premium Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Row(
                  children: [
                    PremiumIconButton(
                      icon: Icons.arrow_back,
                      onTap: () => Navigator.pop(context),
                      size: 44,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GoldShimmerText(
                            'achievements'.tr(),
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$unlockedCount / ${achievements.length} unlocked',
                            style: TextStyle(
                              color: context.accent.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    LevelBadge(level: stats.level, size: 48),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              // XP Progress
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: GlassContainer(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total XP',
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          GoldShimmerText(
                            '${stats.xp} XP',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      XPProgressBar(
                        currentXP: stats.xp,
                        maxXP: stats.xpToNextLevel,
                        level: stats.level,
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              // Tab Bar
              GlassContainer(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(4),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: PremiumColors.accent.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelColor: PremiumColors.accent,
                  unselectedLabelColor: context.textSecondary,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  tabs: const [
                    Tab(text: 'All'),
                    Tab(text: 'Unlocked'),
                    Tab(text: 'Locked'),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

              const SizedBox(height: 16),

              // Achievements List
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _AchievementsList(achievements: achievements),
                    _AchievementsList(
                      achievements: achievements.where((a) => a.unlocked).toList(),
                    ),
                    _AchievementsList(
                      achievements: achievements.where((a) => !a.unlocked).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementsList extends StatelessWidget {
  final List achievements;

  const _AchievementsList({required this.achievements});

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.emoji_events_outlined,
              size: 64,
              color: context.textPrimaryWithOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No achievements yet',
              style: TextStyle(
                color: context.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        final achievement = achievements[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: PremiumAchievementCard(
            title: achievement.title,
            description: achievement.description,
            unlocked: achievement.unlocked,
            icon: Icons.emoji_events,
            xpReward: 50,
          ),
        ).animate().fadeIn(
          delay: Duration(milliseconds: 50 * index),
          duration: 400.ms,
        ).slideX(begin: 0.1, end: 0);
      },
    );
  }
}
