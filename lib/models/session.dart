import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';
part 'session.g.dart';

@freezed
class ClimbingSession with _$ClimbingSession {
  const factory ClimbingSession({
    required String id,
    required String userId,
    String? areaId,
    required DateTime date,
    String? weather,
    int? temperature,
    String? notes,
    required DateTime createdAt,
  }) = _ClimbingSession;

  factory ClimbingSession.fromJson(Map<String, dynamic> json) => _$ClimbingSessionFromJson(json);
}
