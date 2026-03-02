// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem_photo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProblemPhotoImpl _$$ProblemPhotoImplFromJson(Map<String, dynamic> json) =>
    _$ProblemPhotoImpl(
      id: json['id'] as String,
      problemId: json['problemId'] as String,
      photoUrl: json['photoUrl'] as String,
      isHero: json['isHero'] as bool,
      sortOrder: (json['sortOrder'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ProblemPhotoImplToJson(_$ProblemPhotoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'problemId': instance.problemId,
      'photoUrl': instance.photoUrl,
      'isHero': instance.isHero,
      'sortOrder': instance.sortOrder,
      'createdAt': instance.createdAt.toIso8601String(),
    };
