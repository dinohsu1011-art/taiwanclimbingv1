import 'package:freezed_annotation/freezed_annotation.dart';

part 'area.freezed.dart';
part 'area.g.dart';

@freezed
class Area with _$Area {
  const factory Area({
    required String id,
    required String nameEn,
    required String nameZh,
    String? descriptionEn,
    String? descriptionZh,
    required double latitude,
    required double longitude,
    String? photoUrl,
    required DateTime createdAt,
  }) = _Area;

  factory Area.fromJson(Map<String, dynamic> json) => _$AreaFromJson(json);
}
