import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/area.dart';
import '../models/subarea.dart';
import '../models/boulder.dart';
import '../models/problem.dart';

// Mock areas — Water Flows Forever, Nantou, Taiwan
final areasProvider = Provider<List<Area>>((ref) {
  return [
    Area(
      id: 'area-1',
      nameEn: 'Water Flows Forever',
      nameZh: '水長流',
      descriptionEn: 'A developing bouldering area in Guoxing Township, Nantou. Divided into upstream and downstream sections with many boulders along the riverbed.',
      descriptionZh: '位於南投國姓鄉的抱石岩區，分為上游與下游區域，河床邊有眾多岩塊與路線。',
      latitude: 23.90344,
      longitude: 121.07924,
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
  ];
});

final subareasProvider = Provider<List<Subarea>>((ref) {
  return [
    Subarea(
      id: 'sub-1',
      areaId: 'area-1',
      nameEn: 'Upstream',
      nameZh: '上游區',
      descriptionEn: 'The upstream section with the main concentration of boulders',
      descriptionZh: '上游主要岩塊集中區',
      latitude: 23.9042,
      longitude: 121.0798,
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
    Subarea(
      id: 'sub-2',
      areaId: 'area-1',
      nameEn: 'Downstream',
      nameZh: '下游區',
      descriptionEn: 'The downstream section with riverside boulders',
      descriptionZh: '下游河岸旁的岩塊群',
      latitude: 23.9025,
      longitude: 121.0785,
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
  ];
});

final bouldersProvider = Provider<List<Boulder>>((ref) {
  return [
    Boulder(
      id: 'boulder-1',
      subareaId: 'sub-1',
      nameEn: 'Riverside Slab',
      nameZh: '河岸板岩',
      descriptionEn: 'A smooth slab boulder beside the river with good landings',
      descriptionZh: '河邊一塊光滑的板岩，落地狀況良好',
      latitude: 23.9044,
      longitude: 121.0800,
      landingQuality: 'flat',
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
    Boulder(
      id: 'boulder-2',
      subareaId: 'sub-1',
      nameEn: 'The Cube',
      nameZh: '方塊岩',
      descriptionEn: 'A cube-shaped boulder with routes on multiple faces',
      descriptionZh: '方形岩塊，四面均有路線',
      latitude: 23.9046,
      longitude: 121.0802,
      landingQuality: 'rocky',
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
    Boulder(
      id: 'boulder-3',
      subareaId: 'sub-2',
      nameEn: 'Water Boulder',
      nameZh: '水邊岩',
      descriptionEn: 'A large boulder close to the water with overhanging routes',
      descriptionZh: '靠近水邊的大岩塊，有懸岩路線',
      latitude: 23.9027,
      longitude: 121.0787,
      landingQuality: 'uneven',
      photoUrl: null,
      createdAt: DateTime(2024, 1, 1),
    ),
  ];
});

final problemsProvider = Provider<List<Problem>>((ref) {
  return [
    Problem(
      id: 'prob-1',
      boulderId: 'boulder-1',
      nameEn: 'Easy Slab',
      nameZh: '簡易板岩',
      descriptionEn: 'A gentle slab, great for beginners',
      descriptionZh: '適合初學者的緩坡路線',
      vGrade: 1,
      fontGrade: '5',
      startType: 'stand',
      starRating: 3.0,
      createdAt: DateTime(2024, 1, 1),
    ),
    Problem(
      id: 'prob-2',
      boulderId: 'boulder-1',
      nameEn: 'Slab Project',
      nameZh: '板岩計畫',
      descriptionEn: 'Technical slab with poor feet',
      descriptionZh: '技術性板岩，腳點稀少',
      vGrade: 5,
      fontGrade: '6C/6C+',
      startType: 'sit',
      starRating: 4.0,
      createdAt: DateTime(2024, 1, 1),
    ),
    Problem(
      id: 'prob-3',
      boulderId: 'boulder-2',
      nameEn: 'Power Pull',
      nameZh: '力量拉扯',
      descriptionEn: 'Dynamic move off the lip',
      descriptionZh: '岩緣爆發性動作',
      vGrade: 7,
      fontGrade: '7A+',
      startType: 'sit',
      starRating: 4.5,
      createdAt: DateTime(2024, 1, 1),
    ),
    Problem(
      id: 'prob-4',
      boulderId: 'boulder-3',
      nameEn: 'Cave Traverse',
      nameZh: '洞穴橫渡',
      descriptionEn: 'Long roof traverse',
      descriptionZh: '長距離屋頂橫渡',
      vGrade: 9,
      fontGrade: '7C',
      startType: 'sit',
      starRating: 5.0,
      createdAt: DateTime(2024, 1, 1),
    ),
  ];
});

// Filtered problems by grade range
final filteredProblemsProvider = Provider.family<List<Problem>, ({int? minGrade, int? maxGrade})>((ref, filter) {
  final problems = ref.watch(problemsProvider);
  return problems.where((p) {
    if (filter.minGrade != null && p.vGrade < filter.minGrade!) return false;
    if (filter.maxGrade != null && p.vGrade > filter.maxGrade!) return false;
    return true;
  }).toList();
});

// Problems for a specific boulder
final problemsForBoulderProvider = Provider.family<List<Problem>, String>((ref, boulderId) {
  return ref.watch(problemsProvider).where((p) => p.boulderId == boulderId).toList();
});

// Boulders for a specific subarea
final bouldersForSubareaProvider = Provider.family<List<Boulder>, String>((ref, subareaId) {
  return ref.watch(bouldersProvider).where((b) => b.subareaId == subareaId).toList();
});

// Subareas for a specific area
final subareasForAreaProvider = Provider.family<List<Subarea>, String>((ref, areaId) {
  return ref.watch(subareasProvider).where((s) => s.areaId == areaId).toList();
});

// Hardest grade for a boulder (for pin coloring)
final hardestGradeForBoulderProvider = Provider.family<int, String>((ref, boulderId) {
  final problems = ref.watch(problemsForBoulderProvider(boulderId));
  if (problems.isEmpty) return 0;
  return problems.map((p) => p.vGrade).reduce((a, b) => a > b ? a : b);
});
