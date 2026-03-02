import 'package:flutter_riverpod/flutter_riverpod.dart';

class MapState {
  final double zoomLevel;
  final String? selectedAreaId;
  final String? selectedSubareaId;
  final String? selectedBoulderId;
  final int? gradeFilterMin;
  final int? gradeFilterMax;

  const MapState({
    this.zoomLevel = 8.0,
    this.selectedAreaId,
    this.selectedSubareaId,
    this.selectedBoulderId,
    this.gradeFilterMin,
    this.gradeFilterMax,
  });

  MapState copyWith({
    double? zoomLevel,
    String? selectedAreaId,
    String? selectedSubareaId,
    String? selectedBoulderId,
    int? gradeFilterMin,
    int? gradeFilterMax,
  }) {
    return MapState(
      zoomLevel: zoomLevel ?? this.zoomLevel,
      selectedAreaId: selectedAreaId ?? this.selectedAreaId,
      selectedSubareaId: selectedSubareaId ?? this.selectedSubareaId,
      selectedBoulderId: selectedBoulderId ?? this.selectedBoulderId,
      gradeFilterMin: gradeFilterMin ?? this.gradeFilterMin,
      gradeFilterMax: gradeFilterMax ?? this.gradeFilterMax,
    );
  }
}

class MapStateNotifier extends StateNotifier<MapState> {
  MapStateNotifier() : super(const MapState());

  void setZoom(double zoom) => state = state.copyWith(zoomLevel: zoom);
  void selectArea(String? id) => state = state.copyWith(selectedAreaId: id);
  void selectSubarea(String? id) => state = state.copyWith(selectedSubareaId: id);
  void selectBoulder(String? id) => state = state.copyWith(selectedBoulderId: id);
  void setGradeFilter(int? min, int? max) => state = state.copyWith(gradeFilterMin: min, gradeFilterMax: max);
  void reset() => state = const MapState();
}

final mapStateProvider = StateNotifierProvider<MapStateNotifier, MapState>(
  (ref) => MapStateNotifier(),
);
