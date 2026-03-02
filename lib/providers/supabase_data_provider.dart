import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/area_service.dart';
import '../services/tick_service.dart';
import '../models/area.dart';
import '../models/subarea.dart';
import '../models/boulder.dart';
import '../models/problem.dart';
import '../models/tick.dart';
import '../models/project.dart';
import '../models/session.dart';

// Service providers
final areaServiceProvider = Provider<AreaService>((ref) => AreaService());
final tickServiceProvider = Provider<TickService>((ref) => TickService());

// Data providers
final supabaseAreasProvider = FutureProvider<List<Area>>((ref) async {
  return ref.watch(areaServiceProvider).fetchAreas();
});

final supabaseSubareasProvider = FutureProvider<List<Subarea>>((ref) async {
  return ref.watch(areaServiceProvider).fetchSubareas();
});

final supabaseBouldersProvider = FutureProvider<List<Boulder>>((ref) async {
  return ref.watch(areaServiceProvider).fetchBoulders();
});

final supabaseProblemsProvider = FutureProvider<List<Problem>>((ref) async {
  return ref.watch(areaServiceProvider).fetchProblems();
});

final problemsForBoulderSupabaseProvider =
    FutureProvider.family<List<Problem>, String>((ref, boulderId) async {
  return ref.watch(areaServiceProvider).fetchProblemsForBoulder(boulderId);
});

// Ticks
final ticksProvider = FutureProvider<List<Tick>>((ref) async {
  return ref.watch(tickServiceProvider).fetchTicks();
});

// Projects
final projectsProvider = FutureProvider<List<Project>>((ref) async {
  return ref.watch(tickServiceProvider).fetchProjects();
});

// Sessions
final sessionsProvider = FutureProvider<List<ClimbingSession>>((ref) async {
  return ref.watch(tickServiceProvider).fetchSessions();
});
