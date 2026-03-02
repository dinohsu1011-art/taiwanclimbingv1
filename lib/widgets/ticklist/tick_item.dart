import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../models/tick.dart';
import '../../models/problem.dart';
import '../../utils/case_utils.dart';
import '../shared/grade_badge.dart';

class TickItem extends StatelessWidget {
  final Tick tick;
  final Problem? problem;
  final String areaName;
  final VoidCallback? onTap;

  const TickItem({
    super.key,
    required this.tick,
    this.problem,
    required this.areaName,
    this.onTap,
  });

  Color get _tickColor {
    switch (tick.tickType) {
      case TickType.flash: return const Color(0xFFFFB800);
      case TickType.send: return AppTheme.primaryLight;
      case TickType.repeat: return AppTheme.onSurface;
    }
  }

  String get _tickLabel {
    switch (tick.tickType) {
      case TickType.flash: return 'Flash';
      case TickType.send: return 'Send';
      case TickType.repeat: return 'Repeat';
    }
  }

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
            // Tick type indicator
            Container(
              width: 4,
              height: 50,
              decoration: BoxDecoration(
                color: _tickColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),

            // Grade badge
            if (problem != null) GradeBadge(vGrade: problem!.vGrade),
            if (problem != null) const SizedBox(width: 12),

            // Problem info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    problem?.nameEn ?? 'Unknown Problem',
                    style: const TextStyle(
                      color: AppTheme.onBackground,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    areaName,
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatDate(tick.tickedAt),
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 11),
                  ),
                ],
              ),
            ),

            // Tick type badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _tickColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _tickColor.withValues(alpha: 0.4)),
              ),
              child: Text(
                _tickLabel,
                style: TextStyle(
                  color: _tickColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: AppTheme.onSurface, size: 16),
          ],
        ),
      ),
    );
  }
}
