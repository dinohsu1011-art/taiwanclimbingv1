import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../models/area.dart';
import '../../models/subarea.dart';
import '../../models/boulder.dart';
import '../../models/problem.dart';
import '../../providers/climbing_data_provider.dart';
import '../shared/grade_badge.dart';
import '../shared/star_rating.dart';

class BrowseList extends ConsumerStatefulWidget {
  final void Function(Problem problem)? onProblemTap;

  const BrowseList({super.key, this.onProblemTap});

  @override
  ConsumerState<BrowseList> createState() => _BrowseListState();
}

class _BrowseListState extends ConsumerState<BrowseList> {
  final Set<String> _expandedAreas = {};
  final Set<String> _expandedSubareas = {};
  final Set<String> _expandedBoulders = {};

  @override
  Widget build(BuildContext context) {
    final areas = ref.watch(areasProvider);
    return Column(
      children: areas.map((area) => _AreaTile(
        area: area,
        isExpanded: _expandedAreas.contains(area.id),
        onToggle: () => setState(() {
          _expandedAreas.contains(area.id)
              ? _expandedAreas.remove(area.id)
              : _expandedAreas.add(area.id);
        }),
        expandedSubareas: _expandedSubareas,
        expandedBoulders: _expandedBoulders,
        onSubareaToggle: (id) => setState(() {
          _expandedSubareas.contains(id) ? _expandedSubareas.remove(id) : _expandedSubareas.add(id);
        }),
        onBoulderToggle: (id) => setState(() {
          _expandedBoulders.contains(id) ? _expandedBoulders.remove(id) : _expandedBoulders.add(id);
        }),
        onProblemTap: widget.onProblemTap,
      )).toList(),
    );
  }
}

class _AreaTile extends ConsumerWidget {
  final Area area;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Set<String> expandedSubareas;
  final Set<String> expandedBoulders;
  final void Function(String) onSubareaToggle;
  final void Function(String) onBoulderToggle;
  final void Function(Problem)? onProblemTap;

  const _AreaTile({
    required this.area,
    required this.isExpanded,
    required this.onToggle,
    required this.expandedSubareas,
    required this.expandedBoulders,
    required this.onSubareaToggle,
    required this.onBoulderToggle,
    this.onProblemTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subareas = ref.watch(subareasForAreaProvider(area.id));
    return Column(
      children: [
        _DrillDownTile(
          title: area.nameEn,
          subtitle: area.nameZh,
          icon: Icons.map_outlined,
          iconColor: AppTheme.primary,
          isExpanded: isExpanded,
          depth: 0,
          onTap: onToggle,
        ),
        if (isExpanded)
          ...subareas.map((s) => _SubareaTile(
            subarea: s,
            isExpanded: expandedSubareas.contains(s.id),
            onToggle: () => onSubareaToggle(s.id),
            expandedBoulders: expandedBoulders,
            onBoulderToggle: onBoulderToggle,
            onProblemTap: onProblemTap,
          )),
      ],
    );
  }
}

class _SubareaTile extends ConsumerWidget {
  final Subarea subarea;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Set<String> expandedBoulders;
  final void Function(String) onBoulderToggle;
  final void Function(Problem)? onProblemTap;

  const _SubareaTile({
    required this.subarea,
    required this.isExpanded,
    required this.onToggle,
    required this.expandedBoulders,
    required this.onBoulderToggle,
    this.onProblemTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boulders = ref.watch(bouldersForSubareaProvider(subarea.id));
    return Column(
      children: [
        _DrillDownTile(
          title: subarea.nameEn,
          subtitle: subarea.nameZh,
          icon: Icons.place_outlined,
          iconColor: AppTheme.primaryLight,
          isExpanded: isExpanded,
          depth: 1,
          onTap: onToggle,
        ),
        if (isExpanded)
          ...boulders.map((b) => _BoulderTile(
            boulder: b,
            isExpanded: expandedBoulders.contains(b.id),
            onToggle: () => onBoulderToggle(b.id),
            onProblemTap: onProblemTap,
          )),
      ],
    );
  }
}

class _BoulderTile extends ConsumerWidget {
  final Boulder boulder;
  final bool isExpanded;
  final VoidCallback onToggle;
  final void Function(Problem)? onProblemTap;

  const _BoulderTile({
    required this.boulder,
    required this.isExpanded,
    required this.onToggle,
    this.onProblemTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problems = ref.watch(problemsForBoulderProvider(boulder.id));
    return Column(
      children: [
        _DrillDownTile(
          title: boulder.nameEn,
          subtitle: boulder.nameZh,
          icon: Icons.terrain,
          iconColor: AppTheme.onSurface,
          isExpanded: isExpanded,
          depth: 2,
          onTap: onToggle,
        ),
        if (isExpanded)
          ...problems.map((p) => _ProblemTile(problem: p, onTap: () => onProblemTap?.call(p))),
      ],
    );
  }
}

class _ProblemTile extends StatelessWidget {
  final Problem problem;
  final VoidCallback onTap;

  const _ProblemTile({required this.problem, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 72, right: 16, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            GradeBadge(vGrade: problem.vGrade),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(problem.nameEn, style: const TextStyle(color: AppTheme.onBackground, fontSize: 13, fontWeight: FontWeight.w500)),
                  Text(problem.nameZh, style: const TextStyle(color: AppTheme.onSurface, fontSize: 11)),
                ],
              ),
            ),
            if (problem.starRating != null) StarRating(rating: problem.starRating!, size: 12),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: AppTheme.onSurface, size: 16),
          ],
        ),
      ),
    );
  }
}

class _DrillDownTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final bool isExpanded;
  final int depth;
  final VoidCallback onTap;

  const _DrillDownTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.isExpanded,
    required this.depth,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: depth * 20.0, right: 16, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: depth == 0 ? AppTheme.surface : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: depth == 0 ? Border.all(color: AppTheme.divider) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(
                    color: AppTheme.onBackground,
                    fontSize: depth == 0 ? 15 : 13,
                    fontWeight: depth == 0 ? FontWeight.w600 : FontWeight.w500,
                  )),
                  Text(subtitle, style: const TextStyle(color: AppTheme.onSurface, fontSize: 11)),
                ],
              ),
            ),
            AnimatedRotation(
              turns: isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: const Icon(Icons.keyboard_arrow_down, color: AppTheme.onSurface, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}
