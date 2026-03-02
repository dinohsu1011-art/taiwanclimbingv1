import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../utils/grade_utils.dart';

class GradeBadge extends StatelessWidget {
  final int vGrade;
  final bool showFont;
  final bool large;

  const GradeBadge({
    super.key,
    required this.vGrade,
    this.showFont = false,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.gradeColor(vGrade);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 12 : 8,
        vertical: large ? 6 : 3,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(large ? 8 : 6),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        showFont
            ? '${GradeUtils.vGradeLabel(vGrade)}  ${GradeUtils.fontGrade(vGrade)}'
            : GradeUtils.vGradeLabel(vGrade),
        style: TextStyle(
          color: color,
          fontSize: large ? 16 : 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
