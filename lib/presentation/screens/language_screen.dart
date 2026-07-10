import "package:flutter/material.dart";
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/config/languages.dart';
import '../providers/language_provider.dart';
import '../widgets/premium_widgets.dart';
import '../../core/config/premium_themes.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _searchQuery = '';
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LanguageProvider>();
    
    // Filter locales based on search
    final filteredLocales = supportedLocales.where((l) {
      final name = localeNames['${l.languageCode}_${l.countryCode}'] ?? '';
      final code = '${l.languageCode}_${l.countryCode}';
      return name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          code.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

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
                            'language'.tr(),
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${supportedLocales.length} languages available',
                            style: TextStyle(
                              color: PremiumColors.accent.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search,
                        color: Colors.white.withValues(alpha: 0.5),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Search languages...',
                            hintStyle: TextStyle(
                              color: Colors.white.withValues(alpha: 0.4),
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: (value) {
                            setState(() => _searchQuery = value);
                          },
                        ),
                      ),
                      if (_searchQuery.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                          child: Icon(
                            Icons.close,
                            color: Colors.white.withValues(alpha: 0.5),
                            size: 20,
                          ),
                        ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              // Language List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: filteredLocales.length,
                  itemBuilder: (context, index) {
                    final locale = filteredLocales[index];
                    final isSelected = provider.locale == locale;
                    final code = '${locale.languageCode}_${locale.countryCode}';
                    final name = localeNames[code] ?? code;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _LanguageTile(
                        name: name,
                        code: code,
                        isSelected: isSelected,
                        onTap: () => provider.setLocale(locale, context),
                      ),
                    ).animate().fadeIn(
                      delay: Duration(milliseconds: 30 * (index % 20)),
                      duration: 300.ms,
                    );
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

class _LanguageTile extends StatelessWidget {
  final String name;
  final String code;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.name,
    required this.code,
    required this.isSelected,
    required this.onTap,
  });

  String _getFlag(String code) {
    final countryCode = code.split('_').last.toUpperCase();
    if (countryCode.length != 2) return '🌍';
    final flag = String.fromCharCodes(
      countryCode.codeUnits.map((c) => c + 127397),
    );
    return flag;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? PremiumColors.accent.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? PremiumColors.accent.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.1),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: PremiumColors.accent.withValues(alpha: 0.2),
                    blurRadius: 12,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Text(
              _getFlag(code),
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: isSelected ? PremiumColors.accent : Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    code,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: PremiumColors.accent.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: PremiumColors.accent,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
