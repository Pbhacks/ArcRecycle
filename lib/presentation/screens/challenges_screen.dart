import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/stats_provider.dart';
import '../widgets/premium_widgets.dart';
import '../../core/config/premium_themes.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StatsProvider>();
    final dailyChallenges = provider.dailyChallenges;
    final weeklyChallenges = provider.weeklyChallenges;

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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GoldShimmerText(
                            'Challenges',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Complete challenges for bonus XP',
                            style: TextStyle(
                              color: context.accent.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _XPBonus(
                      dailyChallenges: dailyChallenges,
                      weeklyChallenges: weeklyChallenges,
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              const SizedBox(height: 16),

              // Tab Bar
              GlassContainer(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(4),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    gradient: LinearGradient(colors: PremiumColors.gradientPrimary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelColor: context.textPrimary,
                  unselectedLabelColor: context.textSecondary,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  tabs: const [
                    Tab(text: 'Daily'),
                    Tab(text: 'Weekly'),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              const SizedBox(height: 20),

              // Challenge Lists
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _ChallengesList(
                      challenges: dailyChallenges,
                      emptyMessage: 'No daily challenges',
                    ),
                    _ChallengesList(
                      challenges: weeklyChallenges,
                      emptyMessage: 'No weekly challenges',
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

class _XPBonus extends StatelessWidget {
  final List<Challenge> dailyChallenges;
  final List<Challenge> weeklyChallenges;

  const _XPBonus({
    required this.dailyChallenges,
    required this.weeklyChallenges,
  });

  @override
  Widget build(BuildContext context) {
    final completedDaily = dailyChallenges.where((c) => c.isCompleted).length;
    final completedWeekly = weeklyChallenges.where((c) => c.isCompleted).length;
    final totalXP = dailyChallenges.where((c) => c.isCompleted).fold(0, (sum, c) => sum + c.xpReward) +
        weeklyChallenges.where((c) => c.isCompleted).fold(0, (sum, c) => sum + c.xpReward);

    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bolt,
                color: PremiumColors.orange,
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                '$totalXP XP',
                style: TextStyle(
                  color: PremiumColors.orange,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            '${completedDaily + completedWeekly} done',
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengesList extends StatelessWidget {
  final List<Challenge> challenges;
  final String emptyMessage;

  const _ChallengesList({
    required this.challenges,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (challenges.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.sports_score,
              size: 64,
              color: context.textPrimaryWithOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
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
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _ChallengeCard(challenge: challenge),
        ).animate()
            .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms)
            .slideX(begin: 0.1, end: 0);
      },
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final Challenge challenge;

  const _ChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: challenge.isCompleted
                        ? [Colors.green, Colors.green.shade700]
                        : PremiumColors.gradientPrimary,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  challenge.isCompleted ? Icons.check : Icons.sports_score,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.title,
                      style: TextStyle(
                        color: challenge.isCompleted
                            ? Colors.green
                            : context.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      challenge.description,
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: challenge.isCompleted
                      ? Colors.green.withValues(alpha: 0.2)
                      : PremiumColors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bolt,
                      color: challenge.isCompleted ? Colors.green : PremiumColors.orange,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+${challenge.xpReward}',
                      style: TextStyle(
                        color: challenge.isCompleted ? Colors.green : PremiumColors.orange,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress Bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${challenge.progress}/${challenge.target}',
                    style: TextStyle(
                      color: context.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '${(challenge.progressPercent * 100).toInt()}%',
                    style: TextStyle(
                      color: challenge.isCompleted
                          ? Colors.green
                          : PremiumColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: challenge.progressPercent,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: challenge.isCompleted
                            ? [Colors.green, Colors.green.shade400]
                            : PremiumColors.gradientPrimary,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
