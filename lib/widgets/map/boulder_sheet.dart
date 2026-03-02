import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../models/boulder.dart';
import '../../models/problem.dart';
import '../../providers/climbing_data_provider.dart';
import '../shared/grade_badge.dart';
import '../shared/star_rating.dart';
import 'problem_popup.dart';

class BoulderSheet extends ConsumerWidget {
  final Boulder boulder;

  const BoulderSheet({super.key, required this.boulder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problems = ref.watch(problemsForBoulderProvider(boulder.id));

    return DraggableScrollableSheet(
      initialChildSize: 0.45,
      minChildSize: 0.3,
      maxChildSize: 0.85,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Drag handle
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  children: [
                    // Boulder header
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                boulder.nameEn,
                                style: const TextStyle(
                                  color: AppTheme.onBackground,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                boulder.nameZh,
                                style: const TextStyle(color: AppTheme.onSurface, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                        if (boulder.landingQuality != null)
                          _LandingBadge(quality: boulder.landingQuality!),
                      ],
                    ),

                    if (boulder.descriptionEn != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        boulder.descriptionEn!,
                        style: const TextStyle(color: AppTheme.onSurface, fontSize: 14, height: 1.5),
                      ),
                    ],

                    const SizedBox(height: 20),
                    Text(
                      '${problems.length} Problem${problems.length == 1 ? '' : 's'}',
                      style: const TextStyle(
                        color: AppTheme.onBackground,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Problem list
                    ...problems.map((p) => _ProblemRow(
                      problem: p,
                      onTap: () => _showProblemDetail(context, p),
                    )),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showProblemDetail(BuildContext context, Problem problem) {
    Navigator.of(context).pop(); // Close boulder sheet
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProblemPopup(problem: problem, boulder: boulder),
    );
  }
}

class _ProblemRow extends StatelessWidget {
  final Problem problem;
  final VoidCallback onTap;

  const _ProblemRow({required this.problem, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surfaceVariant,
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
                  Text(
                    problem.nameEn,
                    style: const TextStyle(
                      color: AppTheme.onBackground,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    problem.nameZh,
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
                  ),
                ],
              ),
            ),
            if (problem.starRating != null) ...[
              StarRating(rating: problem.starRating!),
              const SizedBox(width: 4),
            ],
            if (problem.startType != null)
              Icon(
                problem.startType == 'sit' ? Icons.airline_seat_recline_normal : Icons.accessibility_new,
                color: AppTheme.onSurface,
                size: 16,
              ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: AppTheme.onSurface, size: 18),
          ],
        ),
      ),
    );
  }
}

class _LandingBadge extends StatelessWidget {
  final String quality;
  const _LandingBadge({required this.quality});

  Color get _color {
    switch (quality) {
      case 'flat': return const Color(0xFF4CAF50);
      case 'rocky': return const Color(0xFFFF9800);
      case 'uneven': return const Color(0xFFFF9800);
      case 'poor': return const Color(0xFFF44336);
      default: return AppTheme.onSurface;
    }
  }

  String get _label {
    switch (quality) {
      case 'flat': return 'Good Landing';
      case 'rocky': return 'Rocky';
      case 'uneven': return 'Uneven';
      case 'poor': return 'Poor Landing';
      default: return quality;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_outlined, color: _color, size: 12),
          const SizedBox(width: 4),
          Text(_label, style: TextStyle(color: _color, fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
