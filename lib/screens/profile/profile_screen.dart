import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/tick.dart';
import '../../models/session.dart';
import '../../providers/climbing_data_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/case_utils.dart';
import '../../widgets/profile/grade_pyramid.dart';
import '../../widgets/profile/stats_card.dart';

// Mock data for testing (replaced with real Supabase data when auth is set up)
final _mockProfileTicksProvider = Provider<List<Tick>>((ref) {
  final now = DateTime.now();
  return [
    Tick(id: 't1', userId: 'u1', problemId: 'prob-3', tickType: TickType.flash,
        tickedAt: now.subtract(const Duration(days: 2)), createdAt: now.subtract(const Duration(days: 2))),
    Tick(id: 't2', userId: 'u1', problemId: 'prob-1', tickType: TickType.send,
        tickedAt: now.subtract(const Duration(days: 5)), createdAt: now.subtract(const Duration(days: 5))),
    Tick(id: 't3', userId: 'u1', problemId: 'prob-4', tickType: TickType.send,
        tickedAt: now.subtract(const Duration(days: 10)), createdAt: now.subtract(const Duration(days: 10))),
    Tick(id: 't4', userId: 'u1', problemId: 'prob-2', tickType: TickType.repeat,
        tickedAt: now.subtract(const Duration(days: 14)), createdAt: now.subtract(const Duration(days: 14))),
  ];
});

final _mockSessionsProvider = Provider<List<ClimbingSession>>((ref) {
  final now = DateTime.now();
  return [
    ClimbingSession(id: 's1', userId: 'u1', areaId: 'area-1',
        date: now.subtract(const Duration(days: 2)),
        weather: 'Sunny', temperature: 22, notes: 'Great conditions!',
        createdAt: now.subtract(const Duration(days: 2))),
    ClimbingSession(id: 's2', userId: 'u1', areaId: 'area-1',
        date: now.subtract(const Duration(days: 10)),
        weather: 'Cloudy', temperature: 18,
        createdAt: now.subtract(const Duration(days: 10))),
  ];
});

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _showSettings = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ticks = ref.watch(_mockProfileTicksProvider);
    final sessions = ref.watch(_mockSessionsProvider);
    final problems = ref.watch(problemsProvider);
    final areas = ref.watch(areasProvider);
    final isSignedIn = ref.watch(isSignedInProvider);

    final problemMap = {for (final p in problems) p.id: p};
    final areaMap = {for (final a in areas) a.id: a};

    // Compute stats
    final sends = ticks.where((t) => t.tickType == TickType.flash || t.tickType == TickType.send).toList();
    final uniqueSends = sends.map((t) => t.problemId).toSet().length;
    final hardestGrade = sends.isEmpty ? null
        : sends.map((t) => problemMap[t.problemId]?.vGrade ?? 0).reduce((a, b) => a > b ? a : b);
    final flashCount = ticks.where((t) => t.tickType == TickType.flash).length;

    // Grade pyramid data
    final Map<int, int> gradeCounts = {};
    for (final tick in sends) {
      final grade = problemMap[tick.problemId]?.vGrade;
      if (grade != null) gradeCounts[grade] = (gradeCounts[grade] ?? 0) + 1;
    }

    // Favorite area
    final boulders = ref.watch(bouldersProvider);
    final subareas = ref.watch(subareasProvider);
    final boulderMap = {for (final b in boulders) b.id: b};
    final subareaMap = {for (final s in subareas) s.id: s};
    final Map<String, int> areaTicks = {};
    for (final tick in ticks) {
      final problem = problemMap[tick.problemId];
      if (problem == null) continue;
      final boulder = boulderMap[problem.boulderId];
      if (boulder == null) continue;
      final subarea = subareaMap[boulder.subareaId];
      if (subarea == null) continue;
      areaTicks[subarea.areaId] = (areaTicks[subarea.areaId] ?? 0) + 1;
    }
    String? favoriteAreaId = areaTicks.isEmpty ? null
        : areaTicks.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    final favoriteAreaName = favoriteAreaId != null ? areaMap[favoriteAreaId]?.nameEn : null;

    return ColoredBox(
      color: AppTheme.background,
      child: SafeArea(
        bottom: false,
        child: _showSettings
            ? _SettingsView(onBack: () => setState(() => _showSettings = false))
            : CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.tabProfile, style: const TextStyle(color: AppTheme.onBackground, fontSize: 28, fontWeight: FontWeight.bold)),
                                const Text('個人檔案', style: TextStyle(color: AppTheme.onSurface, fontSize: 15)),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings_outlined, color: AppTheme.onSurface),
                            onPressed: () => setState(() => _showSettings = true),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Avatar + name
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppTheme.primaryLight, width: 2),
                            ),
                            child: const Icon(Icons.person, color: AppTheme.primaryLight, size: 32),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isSignedIn ? 'Climber' : 'Guest Climber',
                                  style: const TextStyle(color: AppTheme.onBackground, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  isSignedIn ? 'Member' : 'Sign in to save your ticks',
                                  style: const TextStyle(color: AppTheme.onSurface, fontSize: 13),
                                ),
                                if (!isSignedIn) ...[
                                  const SizedBox(height: 6),
                                  GestureDetector(
                                    onTap: () => context.push('/login'),
                                    child: const Text('Sign In \u2192', style: TextStyle(color: AppTheme.primaryLight, fontSize: 13, fontWeight: FontWeight.w600)),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Stats grid
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Stats', style: TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: StatsCard(
                                  label: 'Unique Sends',
                                  value: '$uniqueSends',
                                  icon: Icons.check_circle_outline,
                                  color: AppTheme.primaryLight,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: StatsCard(
                                  label: l10n.hardestGrade,
                                  value: hardestGrade != null ? 'V$hardestGrade' : '\u2014',
                                  icon: Icons.trending_up,
                                  color: hardestGrade != null ? AppTheme.gradeColor(hardestGrade) : AppTheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: StatsCard(
                                  label: 'Flashes',
                                  value: '$flashCount',
                                  icon: Icons.bolt,
                                  color: const Color(0xFFFFB800),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: StatsCard(
                                  label: 'Favorite Area',
                                  value: favoriteAreaName ?? '\u2014',
                                  icon: Icons.place_outlined,
                                  color: AppTheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Grade pyramid
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.gradePyramid, style: const TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold)),
                          const Text('\u96e3\u5ea6\u5206\u5e03', style: TextStyle(color: AppTheme.onSurface, fontSize: 13)),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 180,
                            child: GradePyramid(gradeCounts: gradeCounts),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Session history
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                      child: const Text('Session History', style: TextStyle(color: AppTheme.onBackground, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, i) {
                          final session = sessions[i];
                          final areaName = session.areaId != null ? areaMap[session.areaId]?.nameEn ?? '' : '';
                          // Count ticks in this session
                          final sessionTickCount = ticks.where((t) => t.sessionId == session.id).length;
                          return _SessionTile(
                            session: session,
                            areaName: areaName,
                            tickCount: sessionTickCount,
                            formatDate: formatDate,
                          );
                        },
                        childCount: sessions.length,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _SessionTile extends StatelessWidget {
  final ClimbingSession session;
  final String areaName;
  final int tickCount;
  final String Function(DateTime) formatDate;

  const _SessionTile({
    required this.session,
    required this.areaName,
    required this.tickCount,
    required this.formatDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.terrain, color: AppTheme.primaryLight, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  areaName.isNotEmpty ? areaName : 'Climbing Session',
                  style: const TextStyle(color: AppTheme.onBackground, fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Text(
                  formatDate(session.date),
                  style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
                ),
                if (session.weather != null || session.temperature != null)
                  Text(
                    [
                      if (session.weather != null) session.weather!,
                      if (session.temperature != null) '${session.temperature}\u00b0C',
                    ].join(' \u00b7 '),
                    style: const TextStyle(color: AppTheme.onSurface, fontSize: 11),
                  ),
              ],
            ),
          ),
          if (session.notes != null)
            const Icon(Icons.notes, color: AppTheme.onSurface, size: 14),
          const SizedBox(width: 8),
          Text(
            '$tickCount tick${tickCount == 1 ? '' : 's'}',
            style: const TextStyle(color: AppTheme.onSurface, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SettingsView extends ConsumerWidget {
  final VoidCallback onBack;
  const _SettingsView({required this.onBack});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isSignedIn = ref.watch(isSignedInProvider);

    return Column(
      children: [
        // Settings header
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppTheme.onBackground),
                onPressed: onBack,
              ),
              Text(l10n.settings, style: const TextStyle(color: AppTheme.onBackground, fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Language
              _SettingsSection(
                title: 'Language / \u8a9e\u8a00',
                children: [
                  _SettingsTile(
                    icon: Icons.language,
                    title: 'English',
                    trailing: const Icon(Icons.check, color: AppTheme.primaryLight, size: 18),
                    onTap: () {},
                  ),
                  _SettingsTile(
                    icon: Icons.language,
                    title: '\u7e41\u9ad4\u4e2d\u6587',
                    trailing: const SizedBox.shrink(),
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Account
              _SettingsSection(
                title: 'Account',
                children: [
                  if (isSignedIn)
                    _SettingsTile(
                      icon: Icons.logout,
                      title: l10n.signOut,
                      iconColor: Colors.red,
                      textColor: Colors.red,
                      trailing: const SizedBox.shrink(),
                      onTap: () async {
                        await ref.read(authServiceProvider).signOut();
                        if (context.mounted) context.go('/login');
                      },
                    )
                  else
                    _SettingsTile(
                      icon: Icons.login,
                      title: l10n.signIn,
                      iconColor: AppTheme.primaryLight,
                      textColor: AppTheme.primaryLight,
                      trailing: const SizedBox.shrink(),
                      onTap: () => context.push('/login'),
                    ),
                ],
              ),

              const SizedBox(height: 20),

              // App info
              _SettingsSection(
                title: 'About',
                children: [
                  _SettingsTile(
                    icon: Icons.info_outline,
                    title: 'Version',
                    trailing: const Text('1.0.0', style: TextStyle(color: AppTheme.onSurface, fontSize: 13)),
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(title, style: const TextStyle(color: AppTheme.onSurface, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback onTap;
  final Color iconColor;
  final Color textColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.trailing,
    required this.onTap,
    this.iconColor = AppTheme.onSurface,
    this.textColor = AppTheme.onBackground,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: TextStyle(color: textColor, fontSize: 15))),
            trailing,
          ],
        ),
      ),
    );
  }
}
