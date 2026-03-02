import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../providers/climbing_data_provider.dart';

class MapSearchBar extends ConsumerStatefulWidget {
  final Future<void> Function({required double latitude, required double longitude, double zoom}) onLocationSelected;

  const MapSearchBar({super.key, required this.onLocationSelected});

  @override
  ConsumerState<MapSearchBar> createState() => _MapSearchBarState();
}

class _MapSearchBarState extends ConsumerState<MapSearchBar> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  bool _showResults = false;
  List<_SearchResult> _results = [];

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _showResults = false;
      });
      return;
    }
    final q = query.toLowerCase();
    final results = <_SearchResult>[];

    final areas = ref.read(areasProvider);
    final subareas = ref.read(subareasProvider);
    final boulders = ref.read(bouldersProvider);
    final problems = ref.read(problemsProvider);

    for (final a in areas) {
      if (a.nameEn.toLowerCase().contains(q) || a.nameZh.contains(q)) {
        results.add(_SearchResult(
          label: a.nameEn,
          sublabel: 'Area',
          lat: a.latitude,
          lng: a.longitude,
          zoom: 11.0,
        ));
      }
    }
    for (final s in subareas) {
      if (s.nameEn.toLowerCase().contains(q) || s.nameZh.contains(q)) {
        results.add(_SearchResult(
          label: s.nameEn,
          sublabel: 'Subarea',
          lat: s.latitude,
          lng: s.longitude,
          zoom: 13.0,
        ));
      }
    }
    for (final b in boulders) {
      if (b.nameEn.toLowerCase().contains(q) || b.nameZh.contains(q)) {
        results.add(_SearchResult(
          label: b.nameEn,
          sublabel: 'Boulder',
          lat: b.latitude,
          lng: b.longitude,
          zoom: 15.0,
        ));
      }
    }
    for (final p in problems) {
      if (!p.nameEn.toLowerCase().contains(q) && !p.nameZh.contains(q)) continue;
      final boulder = boulders.where((b) => b.id == p.boulderId).firstOrNull;
      if (boulder == null) continue;
      results.add(_SearchResult(
        label: p.nameEn,
        sublabel: 'V${p.vGrade} Problem',
        lat: boulder.latitude,
        lng: boulder.longitude,
        zoom: 15.0,
      ));
    }

    setState(() {
      _results = results.take(8).toList();
      _showResults = results.isNotEmpty;
    });
  }

  void _selectResult(_SearchResult result) {
    _controller.text = result.label;
    _focusNode.unfocus();
    setState(() => _showResults = false);
    widget.onLocationSelected(
      latitude: result.lat,
      longitude: result.lng,
      zoom: result.zoom,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onChanged,
            style: const TextStyle(color: AppTheme.onBackground),
            decoration: InputDecoration(
              hintText: 'Search areas, boulders, problems...',
              hintStyle: const TextStyle(color: AppTheme.onSurface),
              prefixIcon: const Icon(Icons.search, color: AppTheme.onSurface),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: AppTheme.onSurface),
                      onPressed: () {
                        _controller.clear();
                        _onChanged('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        if (_showResults)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 8,
                ),
              ],
            ),
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _results.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: AppTheme.divider),
              itemBuilder: (_, i) {
                final r = _results[i];
                return ListTile(
                  dense: true,
                  title: Text(
                    r.label,
                    style: const TextStyle(
                      color: AppTheme.onBackground,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    r.sublabel,
                    style: const TextStyle(
                      color: AppTheme.onSurface,
                      fontSize: 12,
                    ),
                  ),
                  leading: const Icon(
                    Icons.place_outlined,
                    color: AppTheme.primaryLight,
                    size: 20,
                  ),
                  onTap: () => _selectResult(r),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _SearchResult {
  final String label;
  final String sublabel;
  final double lat;
  final double lng;
  final double zoom;

  const _SearchResult({
    required this.label,
    required this.sublabel,
    required this.lat,
    required this.lng,
    required this.zoom,
  });
}
