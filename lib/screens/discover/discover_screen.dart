import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/problem.dart';
import '../../providers/climbing_data_provider.dart';
import '../../widgets/discover/problem_card.dart';
import '../../widgets/discover/browse_list.dart';
import '../../widgets/shared/grade_badge.dart';
import '../../widgets/shared/star_rating.dart';

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  int? _gradeFilter;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final problems = ref.watch(problemsProvider);
    final boulders = ref.watch(bouldersProvider);
    final areas = ref.watch(areasProvider);

    // Build lookup maps
    final boulderMap = {for (final b in boulders) b.id: b};
    final subareas = ref.watch(subareasProvider);
    final subareaMap = {for (final s in subareas) s.id: s};
    final areaMap = {for (final a in areas) a.id: a};

    // Helper to get area name for a problem
    String areaNameForProblem(Problem p) {
      final boulder = boulderMap[p.boulderId];
      if (boulder == null) return '';
      final subarea = subareaMap[boulder.subareaId];
      if (subarea == null) return '';
      return areaMap[subarea.areaId]?.nameEn ?? '';
    }

    String boulderNameForProblem(Problem p) => boulderMap[p.boulderId]?.nameEn ?? '';

    // Filter problems
    List<Problem> filtered = problems;
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      filtered = filtered.where((p) =>
        p.nameEn.toLowerCase().contains(q) ||
        p.nameZh.contains(q) ||
        boulderNameForProblem(p).toLowerCase().contains(q) ||
        areaNameForProblem(p).toLowerCase().contains(q)
      ).toList();
    }
    if (_gradeFilter != null) {
      filtered = filtered.where((p) => p.vGrade == _gradeFilter).toList();
    }

    // Top-rated problems for curated section
    final topRated = [...problems]
      ..sort((a, b) => (b.starRating ?? 0).compareTo(a.starRating ?? 0));
    final curated = topRated.take(5).toList();

    // Recently added
    final recent = [...problems]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final recentProblems = recent.take(5).toList();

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
                      l10n.discover,
                      style: const TextStyle(
                        color: AppTheme.onBackground,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      '探索',
                      style: TextStyle(color: AppTheme.onSurface, fontSize: 15),
                    ),
                    const SizedBox(height: 16),

                    // Search bar
                    TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      style: const TextStyle(color: AppTheme.onBackground),
                      decoration: InputDecoration(
                        hintText: l10n.searchHint,
                        prefixIcon: const Icon(Icons.search, color: AppTheme.onSurface),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, color: AppTheme.onSurface),
                                onPressed: () => setState(() {
                                  _searchController.clear();
                                  _searchQuery = '';
                                }),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Grade filter chips
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _FilterChip(
                            label: l10n.allGrades,
                            isSelected: _gradeFilter == null,
                            onTap: () => setState(() => _gradeFilter = null),
                          ),
                          ...List.generate(16, (i) => _FilterChip(
                            label: 'V$i',
                            isSelected: _gradeFilter == i,
                            color: AppTheme.gradeColor(i),
                            onTap: () => setState(() => _gradeFilter = _gradeFilter == i ? null : i),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // If searching or filtering, show flat results list
            if (_searchQuery.isNotEmpty || _gradeFilter != null) ...[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    '${filtered.length} result${filtered.length == 1 ? '' : 's'}',
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 13),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) {
                      final p = filtered[i];
                      return _ProblemListTile(
                        problem: p,
                        areaName: areaNameForProblem(p),
                        boulderName: boulderNameForProblem(p),
                        onTap: () {},
                      );
                    },
                    childCount: filtered.length,
                  ),
                ),
              ),
            ] else ...[
              // Curated section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFFFB800), size: 18),
                      const SizedBox(width: 8),
                      Text(
                        l10n.curatedProblems,
                        style: const TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: curated.length,
                    itemBuilder: (_, i) => ProblemCard(
                      problem: curated[i],
                      areaName: areaNameForProblem(curated[i]),
                      boulderName: boulderNameForProblem(curated[i]),
                    ),
                  ),
                ),
              ),

              // Recently added
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Row(
                    children: [
                      const Icon(Icons.new_releases_outlined, color: AppTheme.primaryLight, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        l10n.recentlyAdded,
                        style: const TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: recentProblems.length,
                    itemBuilder: (_, i) => ProblemCard(
                      problem: recentProblems[i],
                      areaName: areaNameForProblem(recentProblems[i]),
                      boulderName: boulderNameForProblem(recentProblems[i]),
                    ),
                  ),
                ),
              ),

              // Browse by area
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Row(
                    children: [
                      const Icon(Icons.map_outlined, color: AppTheme.primaryLight, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        l10n.browseByArea,
                        style: const TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                sliver: SliverToBoxAdapter(
                  child: BrowseList(onProblemTap: (p) {}),
                ),
              ),
            ],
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

  const _FilterChip({
    required this.label,
    required this.isSelected,
    this.color = AppTheme.primaryLight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.25) : AppTheme.surface,
          borderRadius: BorderRadius.circular(18),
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

class _ProblemListTile extends StatelessWidget {
  final Problem problem;
  final String areaName;
  final String boulderName;
  final VoidCallback onTap;

  const _ProblemListTile({
    required this.problem,
    required this.areaName,
    required this.boulderName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            GradeBadge(vGrade: problem.vGrade),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(problem.nameEn, style: const TextStyle(color: AppTheme.onBackground, fontSize: 14, fontWeight: FontWeight.w500)),
                  Text('$areaName · $boulderName', style: const TextStyle(color: AppTheme.onSurface, fontSize: 12)),
                ],
              ),
            ),
            if (problem.starRating != null) StarRating(rating: problem.starRating!),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: AppTheme.onSurface, size: 18),
          ],
        ),
      ),
    );
  }
}
