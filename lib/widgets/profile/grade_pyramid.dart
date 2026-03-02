import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../config/theme.dart';

class GradePyramid extends StatelessWidget {
  /// Map of vGrade -> sendCount
  final Map<int, int> gradeCounts;

  const GradePyramid({super.key, required this.gradeCounts});

  @override
  Widget build(BuildContext context) {
    if (gradeCounts.isEmpty) {
      return const Center(
        child: Text('No sends yet', style: TextStyle(color: AppTheme.onSurface)),
      );
    }

    final maxCount = gradeCounts.values.reduce((a, b) => a > b ? a : b).toDouble();

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxCount + 1,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => AppTheme.surfaceVariant,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final grade = group.x;
              final count = rod.toY.toInt();
              return BarTooltipItem(
                'V$grade\n$count send${count == 1 ? '' : 's'}',
                const TextStyle(color: AppTheme.onBackground, fontSize: 12),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final grade = value.toInt();
                if (!gradeCounts.containsKey(grade)) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'V$grade',
                    style: TextStyle(
                      color: AppTheme.gradeColor(grade),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
              reservedSize: 24,
            ),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(color: AppTheme.divider, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        barGroups: gradeCounts.entries.map((e) {
          final grade = e.key;
          final count = e.value;
          final color = AppTheme.gradeColor(grade);
          return BarChartGroupData(
            x: grade,
            barRods: [
              BarChartRodData(
                toY: count.toDouble(),
                color: color,
                width: 16,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: maxCount + 1,
                  color: color.withValues(alpha: 0.08),
                ),
              ),
            ],
          );
        }).toList()
          ..sort((a, b) => a.x.compareTo(b.x)),
      ),
    );
  }
}
