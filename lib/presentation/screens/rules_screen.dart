import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:easy_localization/easy_localization.dart";
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import "../providers/rule_provider.dart";
import "../widgets/premium_widgets.dart";
import "../../core/config/premium_themes.dart";

class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  Color _getBinColor(String bin) {
    final binLower = bin.toLowerCase();
    if (binLower.contains('recycle') || binLower.contains('blue') || binLower.contains('recyclable')) {
      return Colors.blue;
    } else if (binLower.contains('organic') || binLower.contains('compost') || binLower.contains('green') || 
               binLower.contains('wet') || binLower.contains('bio') || binLower.contains('kitchen')) {
      return Colors.green;
    } else if (binLower.contains('hazardous') || binLower.contains('danger') || binLower.contains('red')) {
      return Colors.red;
    } else if (binLower.contains('landfill') || binLower.contains('trash') || binLower.contains('general') || 
               binLower.contains('restmuell') || binLower.contains('garbage')) {
      return Colors.grey;
    } else if (binLower.contains('yellow') || binLower.contains('jaune') || binLower.contains('gelb')) {
      return Colors.amber;
    } else if (binLower.contains('glass') || binLower.contains('vert') || binLower.contains('glas')) {
      return Colors.teal;
    } else if (binLower.contains('donate') || binLower.contains('charity') || binLower.contains('textile')) {
      return Colors.purple;
    } else if (binLower.contains('e-waste') || binLower.contains('electronic')) {
      return Colors.orange;
    } else if (binLower.contains('burnable') || binLower.contains('burn')) {
      return Colors.deepOrange;
    } else if (binLower.contains('dry')) {
      return Colors.lightBlue;
    }
    return PremiumColors.accent;
  }

  IconData _getBinIcon(String bin) {
    final binLower = bin.toLowerCase();
    if (binLower.contains('recycle') || binLower.contains('recyclable')) {
      return Icons.recycling;
    } else if (binLower.contains('organic') || binLower.contains('compost') || binLower.contains('bio') || 
               binLower.contains('wet') || binLower.contains('kitchen') || binLower.contains('food')) {
      return Icons.eco;
    } else if (binLower.contains('hazardous') || binLower.contains('danger')) {
      return Icons.warning_rounded;
    } else if (binLower.contains('landfill') || binLower.contains('trash') || binLower.contains('garbage')) {
      return Icons.delete;
    } else if (binLower.contains('donate') || binLower.contains('charity')) {
      return Icons.favorite;
    } else if (binLower.contains('e-waste') || binLower.contains('electronic')) {
      return Icons.devices;
    } else if (binLower.contains('glass')) {
      return Icons.local_drink;
    } else if (binLower.contains('paper')) {
      return Icons.article;
    } else if (binLower.contains('textile') || binLower.contains('cloth')) {
      return Icons.checkroom;
    } else if (binLower.contains('burnable') || binLower.contains('burn')) {
      return Icons.local_fire_department;
    }
    return Icons.delete_outline;
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RuleProvider>();
    final rules = provider.currentRules;
    final cities = provider.citiesFor(provider.country);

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
                            'rules'.tr(),
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'local_recycling_guidelines'.tr(),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              // Location Selectors
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: GlassContainer(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: PremiumColors.accent,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'select_location'.tr(),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _PremiumDropdown(
                              label: 'country'.tr(),
                              value: provider.country,
                              items: ['US', 'GB', 'IN', 'DE', 'FR', 'JP', 'AU', 'CA', 'KR', 'CN', 'BR', 'SG', 'AE'],
                              onChanged: (v) {
                                if (v != null) provider.setCountry(v);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _PremiumDropdown(
                              label: 'city'.tr(),
                              value: cities.contains(provider.city) 
                                  ? provider.city 
                                  : (cities.isNotEmpty ? cities.first : null),
                              items: cities,
                              onChanged: (v) {
                                if (v != null) provider.setCity(v);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              // Rules List
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    // Reference Card
                    if (provider.countryReference != null)
                      GlassContainer(
                        padding: const EdgeInsets.all(16),
                        borderGradient: [
                          PremiumColors.accent.withOpacity(0.4),
                          PremiumColors.purple.withOpacity(0.2),
                        ],
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.verified, color: PremiumColors.accent, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Official Source',
                                  style: TextStyle(
                                    color: PremiumColors.accent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              provider.countryReference!['source'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () => _launchUrl(provider.countryReference!['url'] ?? ''),
                              child: Row(
                                children: [
                                  Icon(Icons.link, color: Colors.blue[300], size: 16),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      provider.countryReference!['url'] ?? '',
                                      style: TextStyle(
                                        color: Colors.blue[300],
                                        fontSize: 11,
                                        decoration: TextDecoration.underline,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: 400.ms),
                    
                    if (provider.countryReference != null)
                      const SizedBox(height: 12),
                    
                    // General Rules
                    if (provider.generalRules.isNotEmpty)
                      GlassContainer(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.lightbulb_outline, color: Colors.amber, size: 18),
                                const SizedBox(width: 8),
                                const Text(
                                  'General Guidelines',
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...provider.generalRules.map((rule) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('• ', style: TextStyle(color: Colors.white.withOpacity(0.7))),
                                  Expanded(
                                    child: Text(
                                      rule,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.8),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                          ],
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 400.ms),
                    
                    if (provider.generalRules.isNotEmpty)
                      const SizedBox(height: 12),
                    
                    // Material Rules
                    ...rules.entries.where((e) => e.key != 'localRef').toList().asMap().entries.map((indexedEntry) {
                      final index = indexedEntry.key;
                      final entry = indexedEntry.value;
                      final material = entry.key.toString();
                      final value = entry.value;
                      
                      // Extract bin, action, and details from new structure
                      String bin = '';
                      String action = '';
                      String details = '';
                      
                      if (value is Map) {
                        bin = value['bin']?.toString() ?? '';
                        action = value['action']?.toString() ?? '';
                        details = value['details']?.toString() ?? '';
                      } else {
                        action = value.toString();
                        bin = action;
                      }
                      
                      final displayBin = bin.isNotEmpty ? bin : action;
                      final binColor = _getBinColor(action.isNotEmpty ? action : bin);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _RuleCard(
                          material: material,
                          bin: displayBin,
                          action: action,
                          details: details,
                          binColor: binColor,
                          binIcon: _getBinIcon(action.isNotEmpty ? action : bin),
                        ),
                      ).animate().fadeIn(
                        delay: Duration(milliseconds: 150 + (50 * index)),
                        duration: 400.ms,
                      ).slideX(begin: 0.1, end: 0);
                    }),
                    
                    // Local Reference
                    if (provider.localReference != null)
                      GlassContainer(
                        padding: const EdgeInsets.all(16),
                        child: GestureDetector(
                          onTap: () => _launchUrl(provider.localReference!),
                          child: Row(
                            children: [
                              Icon(Icons.location_city, color: Colors.blue[300], size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Local City Resources',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      provider.localReference!,
                                      style: TextStyle(
                                        color: Colors.blue[300],
                                        fontSize: 11,
                                        decoration: TextDecoration.underline,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.open_in_new, color: Colors.blue[300], size: 16),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: 500.ms, duration: 400.ms),
                    
                    const SizedBox(height: 20),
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

class _PremiumDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _PremiumDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF1A1A1A),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: PremiumColors.accent,
              ),
              items: items
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _RuleCard extends StatelessWidget {
  final String material;
  final String bin;
  final String action;
  final String details;
  final Color binColor;
  final IconData binIcon;

  const _RuleCard({
    required this.material,
    required this.bin,
    required this.binColor,
    required this.binIcon,
    this.action = '',
    this.details = '',
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      borderGradient: [
        binColor.withOpacity(0.3),
        binColor.withOpacity(0.1),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: binColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  binIcon,
                  color: binColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatMaterialName(material),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bin,
                      style: TextStyle(
                        color: binColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (action.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: binColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: binColor.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    _formatAction(action),
                    style: TextStyle(
                      color: binColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.white.withOpacity(0.5),
                    size: 14,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      details,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  String _formatMaterialName(String name) {
    // Convert snake_case or camelCase to Title Case
    return name
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty 
            ? '${word[0].toUpperCase()}${word.substring(1)}' 
            : '')
        .join(' ');
  }
  
  String _formatAction(String action) {
    // Convert snake_case to readable format
    return action
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty 
            ? '${word[0].toUpperCase()}${word.substring(1)}' 
            : '')
        .join(' ');
  }
}
