import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../models/problem.dart';
import '../shared/grade_badge.dart';
import '../shared/star_rating.dart';

class ProblemCard extends StatelessWidget {
  final Problem problem;
  final String areaName;
  final String boulderName;
  final VoidCallback? onTap;

  const ProblemCard({
    super.key,
    required this.problem,
    required this.areaName,
    required this.boulderName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo placeholder
            Container(
              height: 120,
              decoration: const BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Center(
                child: Icon(Icons.terrain, color: AppTheme.onSurface.withValues(alpha: 0.4), size: 36),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GradeBadge(vGrade: problem.vGrade),
                  const SizedBox(height: 6),
                  Text(
                    problem.nameEn,
                    style: const TextStyle(
                      color: AppTheme.onBackground,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    problem.nameZh,
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$areaName · $boulderName',
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (problem.starRating != null) ...[
                    const SizedBox(height: 4),
                    StarRating(rating: problem.starRating!),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
