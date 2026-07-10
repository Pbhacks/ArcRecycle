import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/stats_provider.dart';
import '../widgets/premium_widgets.dart';
import '../../core/config/premium_themes.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  // Mock leaderboard data
  List<LeaderboardEntry> get _mockLeaderboard => [
    LeaderboardEntry(rank: 1, name: 'EcoWarrior', xp: 15420, avatar: '🦸'),
    LeaderboardEntry(rank: 2, name: 'GreenHero', xp: 12850, avatar: '🌿'),
    LeaderboardEntry(rank: 3, name: 'RecycleKing', xp: 11200, avatar: '♻️'),
    LeaderboardEntry(rank: 4, name: 'NatureLover', xp: 9800, avatar: '🌍'),
    LeaderboardEntry(rank: 5, name: 'EarthGuard', xp: 8650, avatar: '🛡️'),
    LeaderboardEntry(rank: 6, name: 'PlanetSaver', xp: 7200, avatar: '🌱'),
    LeaderboardEntry(rank: 7, name: 'CleanQueen', xp: 6100, avatar: '👑'),
    LeaderboardEntry(rank: 8, name: 'BioBoss', xp: 5500, avatar: '🔬'),
    LeaderboardEntry(rank: 9, name: 'WasteWizard', xp: 4800, avatar: '🧙'),
    LeaderboardEntry(rank: 10, name: 'SortMaster', xp: 4200, avatar: '🎯'),
  ];

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsProvider>().stats;
    final leaderboard = _mockLeaderboard;

    return Scaffold(
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: Column(
            children: [
              // Header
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
                      child: GoldShimmerText(
                        'Leaderboard',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    GlassContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.person,
                            color: PremiumColors.accent,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '#42',
                            style: TextStyle(
                              color: PremiumColors.accent,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              const SizedBox(height: 16),

              // Your Stats Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GlassContainer(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: PremiumColors.gradientPrimary),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Text('🏆', style: TextStyle(fontSize: 28)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Ranking',
                              style: TextStyle(
                                color: context.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${stats.xp} XP total',
                              style: TextStyle(
                                color: context.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '#42',
                            style: TextStyle(
                              color: PremiumColors.accent,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'of 1,234',
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              const SizedBox(height: 20),

              // Top 3 Podium
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _PodiumItem(
                      entry: leaderboard[1],
                      height: 80,
                      color: const Color(0xFFC0C0C0),
                    ),
                    _PodiumItem(
                      entry: leaderboard[0],
                      height: 100,
                      color: const Color(0xFFFFD700),
                      isWinner: true,
                    ),
                    _PodiumItem(
                      entry: leaderboard[2],
                      height: 65,
                      color: const Color(0xFFCD7F32),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 600.ms),

              const SizedBox(height: 20),

              // Leaderboard List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: leaderboard.length - 3,
                  itemBuilder: (context, index) {
                    final entry = leaderboard[index + 3];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LeaderboardTile(entry: entry),
                    ).animate()
                        .fadeIn(delay: Duration(milliseconds: 400 + index * 50), duration: 400.ms)
                        .slideX(begin: 0.1, end: 0);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PodiumItem extends StatelessWidget {
  final LeaderboardEntry entry;
  final double height;
  final Color color;
  final bool isWinner;

  const _PodiumItem({
    required this.entry,
    required this.height,
    required this.color,
    this.isWinner = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isWinner)
          const Text('👑', style: TextStyle(fontSize: 24))
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 500.ms),
        const SizedBox(height: 4),
        Text(
          entry.avatar,
          style: const TextStyle(fontSize: 32),
        ),
        const SizedBox(height: 4),
        Text(
          entry.name,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color,
                color.withValues(alpha: 0.6),
              ],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '#${entry.rank}',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${(entry.xp / 1000).toStringAsFixed(1)}k',
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.7),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LeaderboardTile extends StatelessWidget {
  final LeaderboardEntry entry;

  const _LeaderboardTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text(
              '#${entry.rank}',
              style: TextStyle(
                color: context.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.textPrimaryWithOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(entry.avatar, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.name,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bolt,
                color: PremiumColors.orange,
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                '${entry.xp}',
                style: TextStyle(
                  color: PremiumColors.orange,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final int xp;
  final String avatar;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.xp,
    required this.avatar,
  });
}
