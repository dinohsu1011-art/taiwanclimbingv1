// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subarea.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubareaImpl _$$SubareaImplFromJson(Map<String, dynamic> json) =>
    _$SubareaImpl(
      id: json['id'] as String,
      areaId: json['areaId'] as String,
      nameEn: json['nameEn'] as String,
      nameZh: json['nameZh'] as String,
      descriptionEn: json['descriptionEn'] as String?,
      descriptionZh: json['descriptionZh'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      photoUrl: json['photoUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$SubareaImplToJson(_$SubareaImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'areaId': instance.areaId,
      'nameEn': instance.nameEn,
      'nameZh': instance.nameZh,
      'descriptionEn': instance.descriptionEn,
      'descriptionZh': instance.descriptionZh,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'photoUrl': instance.photoUrl,
      'createdAt': instance.createdAt.toIso8601String(),
    };
