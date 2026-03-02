import 'package:freezed_annotation/freezed_annotation.dart';

part 'subarea.freezed.dart';
part 'subarea.g.dart';

@freezed
class Subarea with _$Subarea {
  const factory Subarea({
    required String id,
    required String areaId,
    required String nameEn,
    required String nameZh,
    String? descriptionEn,
    String? descriptionZh,
    required double latitude,
    required double longitude,
    String? photoUrl,
    required DateTime createdAt,
  }) = _Subarea;

  factory Subarea.fromJson(Map<String, dynamic> json) => _$SubareaFromJson(json);
}
