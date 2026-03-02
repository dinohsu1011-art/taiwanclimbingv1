import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import '../../config/theme.dart';
import '../../providers/map_state_provider.dart';
import '../../providers/climbing_data_provider.dart';
import '../../models/boulder.dart';
import '../../widgets/map/boulder_sheet.dart';
import '../../widgets/map/grade_filter.dart';
import '../../widgets/map/map_search_bar.dart';

// Zoom level thresholds
const double kZoomArea = 8.0;
const double kZoomSubarea = 11.0;
const double kZoomBoulder = 13.5;

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  MapboxMap? _mapboxMap;
  CircleAnnotationManager? _circleManager;
  PointAnnotationManager? _pointManager;

  // Track current annotations so we can clear and redraw
  final List<CircleAnnotation> _circleAnnotations = [];
  final List<PointAnnotation> _pointAnnotations = [];

  // Tap event subscription
  Cancelable? _tapSubscription;

  double _currentZoom = 7.0;
  bool _isInitialized = false;

  // Initial camera position — Taiwan (not const: CameraOptions is not const-constructible)
  final CameraOptions _initialCamera = CameraOptions(
    center: Point(coordinates: Position(121.5654, 25.0330)),
    zoom: 7.0,
  );

  @override
  void dispose() {
    _tapSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mapState = ref.watch(mapStateProvider);
    final showGradeFilter = _currentZoom >= kZoomBoulder;

    return Stack(
      children: [
        // Mapbox map
        MapWidget(
          key: const ValueKey('mapWidget'),
          cameraOptions: _initialCamera,
          styleUri: MapboxStyles.DARK,
          onMapCreated: _onMapCreated,
          onCameraChangeListener: _onCameraChange,
          onTapListener: _onMapTap,
        ),

        // Search bar at top
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: MapSearchBar(onLocationSelected: _flyToLocation),
              ),

              // Grade filter — only show when zoomed into boulder level
              if (showGradeFilter)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: GradeFilter(
                    selectedMin: mapState.gradeFilterMin,
                    selectedMax: mapState.gradeFilterMax,
                    onFilterChanged: (min, max) {
                      ref.read(mapStateProvider.notifier).setGradeFilter(min, max);
                      _refreshAnnotations();
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _onMapCreated(MapboxMap mapboxMap) async {
    _mapboxMap = mapboxMap;

    // Create annotation managers
    _circleManager = await mapboxMap.annotations.createCircleAnnotationManager();
    _pointManager = await mapboxMap.annotations.createPointAnnotationManager();

    setState(() => _isInitialized = true);
    _refreshAnnotations();
  }

  void _onCameraChange(CameraChangedEventData data) {
    _mapboxMap?.getCameraState().then((state) {
      if (state.zoom != _currentZoom) {
        setState(() => _currentZoom = state.zoom);
        ref.read(mapStateProvider.notifier).setZoom(state.zoom);
        _refreshAnnotations();
      }
    });
  }

  void _onMapTap(MapContentGestureContext context) {
    // Dismiss bottom sheet on map tap
    if (ref.read(mapStateProvider).selectedBoulderId != null) {
      ref.read(mapStateProvider.notifier).selectBoulder(null);
    }
  }

  Future<void> _refreshAnnotations() async {
    if (!_isInitialized || _mapboxMap == null) return;

    // Cancel previous tap subscription before clearing annotations
    _tapSubscription?.cancel();
    _tapSubscription = null;

    // Clear existing
    await _circleManager?.deleteAll();
    await _pointManager?.deleteAll();
    _circleAnnotations.clear();
    _pointAnnotations.clear();

    if (_currentZoom < kZoomSubarea) {
      await _drawAreaPins();
    } else if (_currentZoom < kZoomBoulder) {
      await _drawSubareaPins();
    } else {
      await _drawBoulderPins();
    }
  }

  Future<void> _drawAreaPins() async {
    final areas = ref.read(areasProvider);
    for (final area in areas) {
      await _circleManager?.create(CircleAnnotationOptions(
        geometry: Point(coordinates: Position(area.longitude, area.latitude)),
        circleRadius: 14.0,
        circleColor: AppTheme.primary.toARGB32(),
        circleStrokeWidth: 2.0,
        circleStrokeColor: Colors.white.toARGB32(),
      ));
    }
  }

  Future<void> _drawSubareaPins() async {
    final subareas = ref.read(subareasProvider);
    for (final subarea in subareas) {
      await _circleManager?.create(CircleAnnotationOptions(
        geometry: Point(coordinates: Position(subarea.longitude, subarea.latitude)),
        circleRadius: 10.0,
        circleColor: AppTheme.primaryLight.toARGB32(),
        circleStrokeWidth: 1.5,
        circleStrokeColor: Colors.white.toARGB32(),
      ));
    }
  }

  Future<void> _drawBoulderPins() async {
    final boulders = ref.read(bouldersProvider);
    final mapState = ref.read(mapStateProvider);

    for (final boulder in boulders) {
      final hardestGrade = ref.read(hardestGradeForBoulderProvider(boulder.id));

      // Apply grade filter
      if (mapState.gradeFilterMin != null && hardestGrade < mapState.gradeFilterMin!) continue;
      if (mapState.gradeFilterMax != null && hardestGrade > mapState.gradeFilterMax!) continue;

      final color = AppTheme.gradeColor(hardestGrade);

      final annotation = await _circleManager?.create(CircleAnnotationOptions(
        geometry: Point(coordinates: Position(boulder.longitude, boulder.latitude)),
        circleRadius: 8.0,
        circleColor: color.toARGB32(),
        circleStrokeWidth: 1.5,
        circleStrokeColor: Colors.white.toARGB32(),
      ));

      if (annotation != null) _circleAnnotations.add(annotation);
    }

    // Set up tap handler for boulders using the non-deprecated tapEvents API
    _tapSubscription = _circleManager?.tapEvents(onTap: (annotation) {
      final pos = annotation.geometry.coordinates;
      // Find boulder nearest to tapped annotation coordinates
      Boulder? nearest;
      double minDist = double.infinity;
      for (final b in boulders) {
        final dist = (b.latitude - pos.lat.toDouble()).abs() +
            (b.longitude - pos.lng.toDouble()).abs();
        if (dist < minDist) {
          minDist = dist;
          nearest = b;
        }
      }
      if (nearest != null) {
        ref.read(mapStateProvider.notifier).selectBoulder(nearest.id);
        _showBoulderSheet(nearest);
      }
    });
  }

  void _showBoulderSheet(Boulder boulder) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BoulderSheet(boulder: boulder),
    );
  }

  Future<void> _flyToLocation({
    required double latitude,
    required double longitude,
    double zoom = 14.0,
  }) async {
    await _mapboxMap?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(longitude, latitude)),
        zoom: zoom,
      ),
      MapAnimationOptions(duration: 1200),
    );
  }
}
