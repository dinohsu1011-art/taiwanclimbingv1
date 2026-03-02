import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

import 'config/theme.dart';
import 'screens/map/map_screen.dart';
import 'screens/discover/discover_screen.dart';
import 'screens/ticklist/ticklist_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/auth/login_screen.dart';

final _router = GoRouter(
  initialLocation: '/map',
  redirect: (context, state) {
    // Allow login screen always
    if (state.matchedLocation == '/login') return null;
    // For now, don't force login — allow guest access
    // TODO: Uncomment to enforce auth:
    // final isSignedIn = ...
    // if (!isSignedIn) return '/login';
    return null;
  },
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/map', builder: (context, state) => const MapScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/discover', builder: (context, state) => const DiscoverScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/ticklist', builder: (context, state) => const TickListScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
          ],
        ),
      ],
    ),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
  ],
);

class TaiwanClimbingApp extends ConsumerWidget {
  const TaiwanClimbingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Taiwan Climbing',
      theme: AppTheme.darkTheme,
      routerConfig: _router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('zh'),
      ],
    );
  }
}

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.map_outlined), activeIcon: const Icon(Icons.map), label: l10n.tabMap),
          BottomNavigationBarItem(icon: const Icon(Icons.explore_outlined), activeIcon: const Icon(Icons.explore), label: l10n.tabDiscover),
          BottomNavigationBarItem(icon: const Icon(Icons.checklist_outlined), activeIcon: const Icon(Icons.checklist), label: l10n.tabTickList),
          BottomNavigationBarItem(icon: const Icon(Icons.person_outline), activeIcon: const Icon(Icons.person), label: l10n.tabProfile),
        ],
      ),
    );
  }
}
