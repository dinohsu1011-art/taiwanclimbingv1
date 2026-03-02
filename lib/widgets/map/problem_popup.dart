import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../models/boulder.dart';
import '../../models/problem.dart';
import '../../models/tick.dart';
import '../../utils/navigation_utils.dart';
import '../shared/grade_badge.dart';
import '../shared/star_rating.dart';
import '../shared/tick_button.dart';

class ProblemPopup extends ConsumerStatefulWidget {
  final Problem problem;
  final Boulder boulder;

  const ProblemPopup({super.key, required this.problem, required this.boulder});

  @override
  ConsumerState<ProblemPopup> createState() => _ProblemPopupState();
}

class _ProblemPopupState extends ConsumerState<ProblemPopup> {
  TickType? _tickType;

  void _onTick(TickType type) {
    setState(() => _tickType = type);
    // TODO Phase 3: write to Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${type.name[0].toUpperCase()}${type.name.substring(1)} logged for ${widget.problem.nameEn}!'),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _addToProjects() {
    // TODO Phase 3: write to Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${widget.problem.nameEn} to projects'),
        backgroundColor: AppTheme.surfaceVariant,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.problem;
    final b = widget.boulder;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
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
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  children: [
                    // Photo placeholder
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_outlined, color: AppTheme.onSurface, size: 40),
                            SizedBox(height: 8),
                            Text('No photo yet', style: TextStyle(color: AppTheme.onSurface)),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Header row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.nameEn,
                                style: const TextStyle(
                                  color: AppTheme.onBackground,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                p.nameZh,
                                style: const TextStyle(color: AppTheme.onSurface, fontSize: 15),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                b.nameEn,
                                style: const TextStyle(color: AppTheme.onSurface, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        GradeBadge(vGrade: p.vGrade, showFont: true, large: true),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Meta row
                    Row(
                      children: [
                        if (p.starRating != null) ...[
                          StarRating(rating: p.starRating!, size: 16),
                          const SizedBox(width: 12),
                        ],
                        if (p.startType != null) ...[
                          Icon(
                            p.startType == 'sit' ? Icons.airline_seat_recline_normal : Icons.accessibility_new,
                            color: AppTheme.onSurface,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            p.startType == 'sit' ? 'Sit Start' : 'Stand Start',
                            style: const TextStyle(color: AppTheme.onSurface, fontSize: 13),
                          ),
                        ],
                      ],
                    ),

                    if (p.descriptionEn != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        p.descriptionEn!,
                        style: const TextStyle(color: AppTheme.onSurface, fontSize: 14, height: 1.6),
                      ),
                    ],

                    if (p.safetyNotesEn != null) ...[
                      const SizedBox(height: 16),
                      _InfoBox(
                        icon: Icons.warning_amber_outlined,
                        label: 'Safety',
                        text: p.safetyNotesEn!,
                        color: const Color(0xFFFF9800),
                      ),
                    ],

                    if (p.firstAscentName != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.person_outline, color: AppTheme.onSurface, size: 14),
                          const SizedBox(width: 6),
                          Text(
                            'FA: ${p.firstAscentName}${p.firstAscentDate != null ? '  ${p.firstAscentDate!.year}' : ''}',
                            style: const TextStyle(color: AppTheme.onSurface, fontSize: 13),
                          ),
                        ],
                      ),
                    ],

                    if (p.betaVideoUrl != null) ...[
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () {/* TODO: launch URL */},
                        child: const Row(
                          children: [
                            Icon(Icons.play_circle_outline, color: AppTheme.primaryLight, size: 16),
                            SizedBox(width: 6),
                            Text('Watch Beta Video', style: TextStyle(color: AppTheme.primaryLight, fontSize: 13)),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),
                    const Divider(color: AppTheme.divider),
                    const SizedBox(height: 16),

                    // Tick section
                    const Text(
                      'Log this climb',
                      style: TextStyle(color: AppTheme.onBackground, fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    TickButton(currentTick: _tickType, onTick: _onTick),

                    const SizedBox(height: 20),

                    // Action buttons row
                    Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            icon: Icons.bookmark_outline,
                            label: 'Add to Projects',
                            onTap: _addToProjects,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionButton(
                            icon: Icons.navigation_outlined,
                            label: 'Navigate Here',
                            color: AppTheme.primaryLight,
                            onTap: () => NavigationUtils.openInGoogleMaps(
                              latitude: b.latitude,
                              longitude: b.longitude,
                              label: b.nameEn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;
  final Color color;

  const _InfoBox({required this.icon, required this.label, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(text, style: TextStyle(color: color.withValues(alpha: 0.8), fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppTheme.onSurface,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
