// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boulder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BoulderImpl _$$BoulderImplFromJson(Map<String, dynamic> json) =>
    _$BoulderImpl(
      id: json['id'] as String,
      subareaId: json['subareaId'] as String,
      nameEn: json['nameEn'] as String,
      nameZh: json['nameZh'] as String,
      descriptionEn: json['descriptionEn'] as String?,
      descriptionZh: json['descriptionZh'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      photoUrl: json['photoUrl'] as String?,
      landingQuality: json['landingQuality'] as String?,
      landingNotesEn: json['landingNotesEn'] as String?,
      landingNotesZh: json['landingNotesZh'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$BoulderImplToJson(_$BoulderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subareaId': instance.subareaId,
      'nameEn': instance.nameEn,
      'nameZh': instance.nameZh,
      'descriptionEn': instance.descriptionEn,
      'descriptionZh': instance.descriptionZh,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'photoUrl': instance.photoUrl,
      'landingQuality': instance.landingQuality,
      'landingNotesEn': instance.landingNotesEn,
      'landingNotesZh': instance.landingNotesZh,
      'createdAt': instance.createdAt.toIso8601String(),
    };
