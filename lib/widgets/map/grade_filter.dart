import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../utils/grade_utils.dart';

class GradeFilter extends StatelessWidget {
  final int? selectedMin;
  final int? selectedMax;
  final void Function(int? min, int? max) onFilterChanged;

  const GradeFilter({
    super.key,
    this.selectedMin,
    this.selectedMax,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppTheme.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: GradeUtils.allGrades.length + 1, // +1 for "All"
        itemBuilder: (context, index) {
          if (index == 0) {
            final isSelected = selectedMin == null && selectedMax == null;
            return _GradePill(
              label: 'All',
              color: AppTheme.primaryLight,
              isSelected: isSelected,
              onTap: () => onFilterChanged(null, null),
            );
          }
          final grade = index - 1;
          final isSelected = selectedMin == grade && selectedMax == grade;
          return _GradePill(
            label: 'V$grade',
            color: AppTheme.gradeColor(grade),
            isSelected: isSelected,
            onTap: () => isSelected
                ? onFilterChanged(null, null)
                : onFilterChanged(grade, grade),
          );
        },
      ),
    );
  }
}

class _GradePill extends StatelessWidget {
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _GradePill({
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : color,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
