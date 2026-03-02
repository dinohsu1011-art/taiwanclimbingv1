import 'package:freezed_annotation/freezed_annotation.dart';

part 'boulder.freezed.dart';
part 'boulder.g.dart';

@freezed
class Boulder with _$Boulder {
  const factory Boulder({
    required String id,
    required String subareaId,
    required String nameEn,
    required String nameZh,
    String? descriptionEn,
    String? descriptionZh,
    required double latitude,
    required double longitude,
    String? photoUrl,
    String? landingQuality,
    String? landingNotesEn,
    String? landingNotesZh,
    required DateTime createdAt,
  }) = _Boulder;

  factory Boulder.fromJson(Map<String, dynamic> json) => _$BoulderFromJson(json);
}
