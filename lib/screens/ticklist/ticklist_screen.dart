import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/tick.dart';
import '../../providers/climbing_data_provider.dart';
import '../../widgets/ticklist/tick_item.dart';

// Mock ticks for testing (replaced with real Supabase data in Phase 5)
final _mockTicksProvider = Provider<List<Tick>>((ref) {
  final now = DateTime.now();
  return [
    Tick(
      id: 'tick-1',
      userId: 'mock-user',
      problemId: 'prob-3',
      tickType: TickType.flash,
      tickedAt: now.subtract(const Duration(days: 2)),
      createdAt: now.subtract(const Duration(days: 2)),
    ),
    Tick(
      id: 'tick-2',
      userId: 'mock-user',
      problemId: 'prob-1',
      tickType: TickType.send,
      tickedAt: now.subtract(const Duration(days: 5)),
      createdAt: now.subtract(const Duration(days: 5)),
    ),
    Tick(
      id: 'tick-3',
      userId: 'mock-user',
      problemId: 'prob-4',
      tickType: TickType.send,
      tickedAt: now.subtract(const Duration(days: 10)),
      createdAt: now.subtract(const Duration(days: 10)),
    ),
    Tick(
      id: 'tick-4',
      userId: 'mock-user',
      problemId: 'prob-2',
      tickType: TickType.repeat,
      tickedAt: now.subtract(const Duration(days: 14)),
      createdAt: now.subtract(const Duration(days: 14)),
    ),
  ];
});

class TickListScreen extends ConsumerStatefulWidget {
  const TickListScreen({super.key});

  @override
  ConsumerState<TickListScreen> createState() => _TickListScreenState();
}

class _TickListScreenState extends ConsumerState<TickListScreen> {
  TickType? _filterType;
  String _sortBy = 'date'; // 'date' | 'grade'

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ticks = ref.watch(_mockTicksProvider);
    final problems = ref.watch(problemsProvider);
    final boulders = ref.watch(bouldersProvider);
    final subareas = ref.watch(subareasProvider);
    final areas = ref.watch(areasProvider);

    // Build lookups
    final problemMap = {for (final p in problems) p.id: p};
    final boulderMap = {for (final b in boulders) b.id: b};
    final subareaMap = {for (final s in subareas) s.id: s};
    final areaMap = {for (final a in areas) a.id: a};

    String areaNameForProblem(String problemId) {
      final p = problemMap[problemId];
      if (p == null) return '';
      final b = boulderMap[p.boulderId];
      if (b == null) return '';
      final s = subareaMap[b.subareaId];
      if (s == null) return '';
      return areaMap[s.areaId]?.nameEn ?? '';
    }

    // Filter
    List<Tick> filtered = _filterType == null
        ? ticks
        : ticks.where((t) => t.tickType == _filterType).toList();

    // Sort
    if (_sortBy == 'date') {
      filtered.sort((a, b) => b.tickedAt.compareTo(a.tickedAt));
    } else {
      filtered.sort((a, b) {
        final gradeA = problemMap[a.problemId]?.vGrade ?? 0;
        final gradeB = problemMap[b.problemId]?.vGrade ?? 0;
        return gradeB.compareTo(gradeA);
      });
    }

    // Stats
    final sends = ticks.where((t) => t.tickType == TickType.flash || t.tickType == TickType.send).toList();
    final uniqueSends = sends.map((t) => t.problemId).toSet().length;
    final hardestGrade = sends.isEmpty
        ? null
        : sends.map((t) => problemMap[t.problemId]?.vGrade ?? 0).reduce((a, b) => a > b ? a : b);

    return ColoredBox(
      color: AppTheme.background,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.myTickList,
                      style: const TextStyle(color: AppTheme.onBackground, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const Text('完攀紀錄', style: TextStyle(color: AppTheme.onSurface, fontSize: 15)),
                    const SizedBox(height: 20),

                    // Stats row
                    Row(
                      children: [
                        _StatCard(
                          label: 'Unique Sends',
                          value: '$uniqueSends',
                          icon: Icons.check_circle_outline,
                          color: AppTheme.primaryLight,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          label: l10n.hardestGrade,
                          value: hardestGrade != null ? 'V$hardestGrade' : '—',
                          icon: Icons.trending_up,
                          color: hardestGrade != null ? AppTheme.gradeColor(hardestGrade) : AppTheme.onSurface,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          label: 'Total Ticks',
                          value: '${ticks.length}',
                          icon: Icons.format_list_numbered,
                          color: AppTheme.onSurface,
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Filter + Sort row
                    Row(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _FilterChip(
                                  label: l10n.allGrades,
                                  isSelected: _filterType == null,
                                  color: AppTheme.primaryLight,
                                  onTap: () => setState(() => _filterType = null),
                                ),
                                _FilterChip(
                                  label: l10n.tickFlash,
                                  isSelected: _filterType == TickType.flash,
                                  color: const Color(0xFFFFB800),
                                  onTap: () => setState(() => _filterType = _filterType == TickType.flash ? null : TickType.flash),
                                ),
                                _FilterChip(
                                  label: l10n.tickSend,
                                  isSelected: _filterType == TickType.send,
                                  color: AppTheme.primaryLight,
                                  onTap: () => setState(() => _filterType = _filterType == TickType.send ? null : TickType.send),
                                ),
                                _FilterChip(
                                  label: l10n.tickRepeat,
                                  isSelected: _filterType == TickType.repeat,
                                  color: AppTheme.onSurface,
                                  onTap: () => setState(() => _filterType = _filterType == TickType.repeat ? null : TickType.repeat),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => setState(() => _sortBy = _sortBy == 'date' ? 'grade' : 'date'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.sort, color: AppTheme.onSurface, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  _sortBy == 'date' ? 'Date' : 'Grade',
                                  style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Tick list
            if (filtered.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.checklist, color: AppTheme.onSurface, size: 48),
                      const SizedBox(height: 12),
                      Text(l10n.noTicksYet, textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.onSurface, fontSize: 16)),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) {
                      final tick = filtered[i];
                      final problem = problemMap[tick.problemId];
                      return TickItem(
                        tick: tick,
                        problem: problem,
                        areaName: areaNameForProblem(tick.problemId),
                        onTap: () {
                          // TODO Phase 5: navigate to map and zoom to this boulder
                        },
                      );
                    },
                    childCount: filtered.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(height: 6),
            Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: AppTheme.onSurface, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.isSelected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.2) : AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? color : AppTheme.divider),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : AppTheme.onSurface,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
