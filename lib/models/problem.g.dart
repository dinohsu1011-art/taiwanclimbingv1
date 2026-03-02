// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProblemImpl _$$ProblemImplFromJson(Map<String, dynamic> json) =>
    _$ProblemImpl(
      id: json['id'] as String,
      boulderId: json['boulderId'] as String,
      nameEn: json['nameEn'] as String,
      nameZh: json['nameZh'] as String,
      descriptionEn: json['descriptionEn'] as String?,
      descriptionZh: json['descriptionZh'] as String?,
      vGrade: (json['vGrade'] as num).toInt(),
      fontGrade: json['fontGrade'] as String?,
      startType: json['startType'] as String?,
      starRating: (json['starRating'] as num?)?.toDouble(),
      safetyNotesEn: json['safetyNotesEn'] as String?,
      safetyNotesZh: json['safetyNotesZh'] as String?,
      firstAscentName: json['firstAscentName'] as String?,
      firstAscentDate: json['firstAscentDate'] == null
          ? null
          : DateTime.parse(json['firstAscentDate'] as String),
      betaVideoUrl: json['betaVideoUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ProblemImplToJson(_$ProblemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'boulderId': instance.boulderId,
      'nameEn': instance.nameEn,
      'nameZh': instance.nameZh,
      'descriptionEn': instance.descriptionEn,
      'descriptionZh': instance.descriptionZh,
      'vGrade': instance.vGrade,
      'fontGrade': instance.fontGrade,
      'startType': instance.startType,
      'starRating': instance.starRating,
      'safetyNotesEn': instance.safetyNotesEn,
      'safetyNotesZh': instance.safetyNotesZh,
      'firstAscentName': instance.firstAscentName,
      'firstAscentDate': instance.firstAscentDate?.toIso8601String(),
      'betaVideoUrl': instance.betaVideoUrl,
      'createdAt': instance.createdAt.toIso8601String(),
    };
