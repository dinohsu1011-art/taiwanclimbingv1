import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';
part 'project.g.dart';

enum ProjectStatus { wishlist, projecting }

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String userId,
    required String problemId,
    @Default(ProjectStatus.wishlist) ProjectStatus status,
    String? notes,
    required DateTime createdAt,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);
}
