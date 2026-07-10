import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../core/services/history_service.dart';
import '../../core/config/premium_themes.dart';
import '../widgets/premium_widgets.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final HistoryService _historyService = HistoryService();
  List<ScanHistoryItem> _items = [];
  bool _isLoading = true;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    await _historyService.initialize();
    setState(() {
      _items = _historyService.items;
      _isLoading = false;
    });
  }

  List<ScanHistoryItem> get _filteredItems {
    switch (_selectedFilter) {
      case 'today':
        return _historyService.getToday();
      case 'week':
        return _historyService.getThisWeek();
      default:
        return _items;
    }
  }

  Color _getBinColor(String binColor) {
    switch (binColor.toLowerCase()) {
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.amber;
      case 'red':
        return Colors.red;
      case 'brown':
        return Colors.brown;
      case 'black':
        return Colors.grey.shade800;
      default:
        return Colors.grey;
    }
  }

  IconData _getLabelIcon(String label) {
    switch (label.toLowerCase()) {
      case 'plastic':
        return Icons.local_drink;
      case 'paper':
        return Icons.article;
      case 'glass':
        return Icons.wine_bar;
      case 'metal':
        return Icons.settings;
      case 'organic':
        return Icons.eco;
      case 'ewaste':
        return Icons.electrical_services;
      case 'hazardous':
        return Icons.warning;
      default:
        return Icons.help_outline;
    }
  }

  Future<void> _deleteItem(ScanHistoryItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ctx.surface,
        title: Text('delete_scan'.tr(), style: TextStyle(color: ctx.textPrimary)),
        content: Text('confirm_delete'.tr(), style: TextStyle(color: ctx.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('cancel'.tr(), style: const TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('delete'.tr(), style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _historyService.deleteScan(item.id);
      setState(() {
        _items = _historyService.items;
      });
    }
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ctx.surface,
        title: Text('clear_history'.tr(), style: TextStyle(color: ctx.textPrimary)),
        content: Text('confirm_clear_all'.tr(), style: TextStyle(color: ctx.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('cancel'.tr(), style: const TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('clear'.tr(), style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _historyService.clearHistory();
      setState(() {
        _items = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: PremiumWavesBackground(
        enableParticles: true,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildFilterChips(),
              _buildStats(),
              Expanded(
                child: _isLoading
                    ? Center(
                        child: CircularProgressIndicator(color: context.accent),
                      )
                    : _filteredItems.isEmpty
                        ? _buildEmptyState()
                        : _buildHistoryList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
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
            'history'.tr().toUpperCase(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          PremiumIconButton(
            icon: Icons.delete_sweep,
            onTap: () {
              if (_items.isNotEmpty) _clearAll();
            },
            size: 44,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _FilterChip(
            label: 'all'.tr(),
            selected: _selectedFilter == 'all',
            onTap: () => setState(() => _selectedFilter = 'all'),
          ),
          const SizedBox(width: 12),
          _FilterChip(
            label: 'today'.tr(),
            selected: _selectedFilter == 'today',
            onTap: () => setState(() => _selectedFilter = 'today'),
          ),
          const SizedBox(width: 12),
          _FilterChip(
            label: 'this_week'.tr(),
            selected: _selectedFilter == 'week',
            onTap: () => setState(() => _selectedFilter = 'week'),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 500.ms);
  }

  Widget _buildStats() {
    final stats = _historyService.getLabelStats();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _StatItem(
              label: 'total_scans'.tr(),
              value: _items.length.toString(),
              icon: Icons.qr_code_scanner,
            ),
            _StatItem(
              label: 'most_common'.tr(),
              value: stats.isEmpty 
                  ? '-' 
                  : stats.entries.reduce((a, b) => a.value > b.value ? a : b).key,
              icon: Icons.trending_up,
            ),
            _StatItem(
              label: 'today'.tr(),
              value: _historyService.getToday().length.toString(),
              icon: Icons.today,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 500.ms);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 80,
            color: context.textTertiary,
          ),
          const SizedBox(height: 16),
          Text(
            'no_history'.tr(),
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'scan_to_start'.tr(),
            style: TextStyle(
              color: context.textTertiary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms, duration: 500.ms);
  }

  Widget _buildHistoryList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filteredItems.length,
      itemBuilder: (context, index) {
        final item = _filteredItems[index];
        return _HistoryItemCard(
          item: item,
          binColor: _getBinColor(item.binColor),
          icon: _getLabelIcon(item.label),
          onDelete: () => _deleteItem(item),
          onTap: () {
            Navigator.pushNamed(context, '/result', arguments: {
              'file': item.imagePath,
              'label': item.label,
              'bin': item.binColor,
              'confidence': item.confidence,
              'fromHistory': true,
            });
          },
        ).animate(delay: Duration(milliseconds: 50 * index))
            .fadeIn(duration: 400.ms)
            .slideX(begin: 0.1, end: 0);
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: selected
              ? LinearGradient(colors: context.isDark ? PremiumColors.gradientPrimary : [PremiumColors.blue, PremiumColors.crystalBlue])
              : null,
          border: selected
              ? null
              : Border.all(color: context.textTertiary),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : context.textSecondary,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: context.accent, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: context.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _HistoryItemCard extends StatelessWidget {
  final ScanHistoryItem item;
  final Color binColor;
  final IconData icon;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _HistoryItemCard({
    required this.item,
    required this.binColor,
    required this.icon,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final file = File(item.imagePath);
    final imageExists = file.existsSync();
    
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: context.surfaceSecondary.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: binColor.withValues(alpha: 0.3), width: 1),
          ),
          child: Row(
            children: [
              // Image thumbnail
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: imageExists
                      ? Image.file(file, fit: BoxFit.cover)
                      : Container(
                          color: Colors.grey.shade800,
                          child: Icon(icon, color: binColor, size: 32),
                        ),
                ),
              ),
              
              // Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: binColor.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.label.toUpperCase(),
                              style: TextStyle(
                                color: binColor,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${(item.confidence * 100).toInt()}%',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 14,
                            color: binColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${item.binColor} ${'bin'.tr()}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(item.scannedAt),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Arrow
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.chevron_right,
                  color: context.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inMinutes < 1) return 'just_now'.tr();
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ${'ago'.tr()}';
    if (diff.inHours < 24) return '${diff.inHours}h ${'ago'.tr()}';
    if (diff.inDays < 7) return '${diff.inDays}d ${'ago'.tr()}';
    
    return DateFormat('MMM d, y').format(date);
  }
}
