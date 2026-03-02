import 'package:freezed_annotation/freezed_annotation.dart';

part 'problem_photo.freezed.dart';
part 'problem_photo.g.dart';

@freezed
class ProblemPhoto with _$ProblemPhoto {
  const factory ProblemPhoto({
    required String id,
    required String problemId,
    required String photoUrl,
    required bool isHero,
    required int sortOrder,
    required DateTime createdAt,
  }) = _ProblemPhoto;

  factory ProblemPhoto.fromJson(Map<String, dynamic> json) => _$ProblemPhotoFromJson(json);
}
