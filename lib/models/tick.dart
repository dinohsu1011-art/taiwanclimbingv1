import 'package:freezed_annotation/freezed_annotation.dart';

part 'tick.freezed.dart';
part 'tick.g.dart';

enum TickType { flash, send, repeat }

@freezed
class Tick with _$Tick {
  const factory Tick({
    required String id,
    required String userId,
    required String problemId,
    required TickType tickType,
    String? sessionId,
    String? notes,
    double? rating,
    required DateTime tickedAt,
    required DateTime createdAt,
  }) = _Tick;

  factory Tick.fromJson(Map<String, dynamic> json) => _$TickFromJson(json);
}
