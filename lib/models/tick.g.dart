// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tick.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TickImpl _$$TickImplFromJson(Map<String, dynamic> json) => _$TickImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      problemId: json['problemId'] as String,
      tickType: $enumDecode(_$TickTypeEnumMap, json['tickType']),
      sessionId: json['sessionId'] as String?,
      notes: json['notes'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      tickedAt: DateTime.parse(json['tickedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$TickImplToJson(_$TickImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'problemId': instance.problemId,
      'tickType': _$TickTypeEnumMap[instance.tickType]!,
      'sessionId': instance.sessionId,
      'notes': instance.notes,
      'rating': instance.rating,
      'tickedAt': instance.tickedAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$TickTypeEnumMap = {
  TickType.flash: 'flash',
  TickType.send: 'send',
  TickType.repeat: 'repeat',
};
