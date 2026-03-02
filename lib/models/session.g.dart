// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClimbingSessionImpl _$$ClimbingSessionImplFromJson(
        Map<String, dynamic> json) =>
    _$ClimbingSessionImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      areaId: json['areaId'] as String?,
      date: DateTime.parse(json['date'] as String),
      weather: json['weather'] as String?,
      temperature: (json['temperature'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ClimbingSessionImplToJson(
        _$ClimbingSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'areaId': instance.areaId,
      'date': instance.date.toIso8601String(),
      'weather': instance.weather,
      'temperature': instance.temperature,
      'notes': instance.notes,
      'createdAt': instance.createdAt.toIso8601String(),
    };
