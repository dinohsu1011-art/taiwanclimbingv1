import 'package:freezed_annotation/freezed_annotation.dart';

part 'problem.freezed.dart';
part 'problem.g.dart';

@freezed
class Problem with _$Problem {
  const factory Problem({
    required String id,
    required String boulderId,
    required String nameEn,
    required String nameZh,
    String? descriptionEn,
    String? descriptionZh,
    required int vGrade,
    String? fontGrade,
    String? startType,
    double? starRating,
    String? safetyNotesEn,
    String? safetyNotesZh,
    String? firstAscentName,
    DateTime? firstAscentDate,
    String? betaVideoUrl,
    required DateTime createdAt,
  }) = _Problem;

  factory Problem.fromJson(Map<String, dynamic> json) => _$ProblemFromJson(json);
}
