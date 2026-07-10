import "package:flutter/material.dart";
import "package:easy_localization/easy_localization.dart";
import 'package:flutter_animate/flutter_animate.dart';
import "../widgets/premium_widgets.dart";
import "../../core/config/premium_themes.dart";

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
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
                        'settings'.tr(),
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              // Settings List
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _SettingsSection(
                      title: 'appearance'.tr(),
                      children: [
                        _SettingsTile(
                          icon: Icons.palette,
                          iconColor: PremiumColors.gold500,
                          title: 'theme'.tr(),
                          subtitle: 'choose_premium_experience'.tr(),
                          onTap: () => Navigator.pushNamed(context, '/theme'),
                        ),
                        _SettingsTile(
                          icon: Icons.language,
                          iconColor: Colors.blue,
                          title: 'language'.tr(),
                          subtitle: 'languages_available'.tr(),
                          onTap: () => Navigator.pushNamed(context, '/language'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _SettingsSection(
                      title: 'recycling'.tr(),
                      children: [
                        _SettingsTile(
                          icon: Icons.rule,
                          iconColor: Colors.green,
                          title: 'rules'.tr(),
                          subtitle: 'local_recycling_guidelines'.tr(),
                          onTap: () => Navigator.pushNamed(context, '/rules'),
                        ),
                        _SettingsTile(
                          icon: Icons.emoji_events,
                          iconColor: Colors.amber,
                          title: 'achievements'.tr(),
                          subtitle: 'view_badges_progress'.tr(),
                          onTap: () => Navigator.pushNamed(context, '/achievements'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _SettingsSection(
                      title: 'account'.tr(),
                      children: [
                        _SettingsTile(
                          icon: Icons.person,
                          iconColor: Colors.purple,
                          title: 'profile'.tr(),
                          subtitle: 'manage_account'.tr(),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.notifications,
                          iconColor: Colors.orange,
                          title: 'notifications'.tr(),
                          subtitle: 'reminder_preferences'.tr(),
                          onTap: () {},
                          trailing: Switch(
                            value: true,
                            onChanged: (_) {},
                            activeColor: PremiumColors.gold500,
                          ),
                        ),
                        _SettingsTile(
                          icon: Icons.privacy_tip,
                          iconColor: Colors.teal,
                          title: 'privacy'.tr(),
                          subtitle: 'data_permissions'.tr(),
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _SettingsSection(
                      title: 'support'.tr(),
                      children: [
                        _SettingsTile(
                          icon: Icons.help_outline,
                          iconColor: Colors.cyan,
                          title: 'help_faq'.tr(),
                          subtitle: 'get_answers'.tr(),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.feedback,
                          iconColor: Colors.pink,
                          title: 'send_feedback'.tr(),
                          subtitle: 'help_improve'.tr(),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.star,
                          iconColor: PremiumColors.goldShimmer,
                          title: 'rate_app'.tr(),
                          subtitle: 'share_experience'.tr(),
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // App Info
                    Center(
                      child: Column(
                        children: [
                          GoldShimmerText(
                            'BinGold',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'version'.tr(),
                            style: TextStyle(
                              color: context.textSecondaryWithOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'made_for_planet'.tr(),
                            style: TextStyle(
                              color: context.textSecondaryWithOpacity(0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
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

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: TextStyle(
              color: PremiumColors.gold500.withOpacity(0.7),
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
        ),
        GlassContainer(
          padding: EdgeInsets.zero,
          child: Column(
            children: children,
          ),
        ),
      ],
    ).animate().fadeIn(duration: 500.ms);
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              trailing ??
                  Icon(
                    Icons.chevron_right,
                    color: context.textTertiary,
                    size: 22,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
