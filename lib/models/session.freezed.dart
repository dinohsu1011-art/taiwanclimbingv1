// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ClimbingSession _$ClimbingSessionFromJson(Map<String, dynamic> json) {
  return _ClimbingSession.fromJson(json);
}

/// @nodoc
mixin _$ClimbingSession {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get areaId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String? get weather => throw _privateConstructorUsedError;
  int? get temperature => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ClimbingSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClimbingSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClimbingSessionCopyWith<ClimbingSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClimbingSessionCopyWith<$Res> {
  factory $ClimbingSessionCopyWith(
          ClimbingSession value, $Res Function(ClimbingSession) then) =
      _$ClimbingSessionCopyWithImpl<$Res, ClimbingSession>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String? areaId,
      DateTime date,
      String? weather,
      int? temperature,
      String? notes,
      DateTime createdAt});
}

/// @nodoc
class _$ClimbingSessionCopyWithImpl<$Res, $Val extends ClimbingSession>
    implements $ClimbingSessionCopyWith<$Res> {
  _$ClimbingSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClimbingSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? areaId = freezed,
    Object? date = null,
    Object? weather = freezed,
    Object? temperature = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      areaId: freezed == areaId
          ? _value.areaId
          : areaId // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weather: freezed == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as String?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ClimbingSessionImplCopyWith<$Res>
    implements $ClimbingSessionCopyWith<$Res> {
  factory _$$ClimbingSessionImplCopyWith(_$ClimbingSessionImpl value,
          $Res Function(_$ClimbingSessionImpl) then) =
      __$$ClimbingSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String? areaId,
      DateTime date,
      String? weather,
      int? temperature,
      String? notes,
      DateTime createdAt});
}

/// @nodoc
class __$$ClimbingSessionImplCopyWithImpl<$Res>
    extends _$ClimbingSessionCopyWithImpl<$Res, _$ClimbingSessionImpl>
    implements _$$ClimbingSessionImplCopyWith<$Res> {
  __$$ClimbingSessionImplCopyWithImpl(
      _$ClimbingSessionImpl _value, $Res Function(_$ClimbingSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of ClimbingSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? areaId = freezed,
    Object? date = null,
    Object? weather = freezed,
    Object? temperature = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$ClimbingSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      areaId: freezed == areaId
          ? _value.areaId
          : areaId // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weather: freezed == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as String?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClimbingSessionImpl implements _ClimbingSession {
  const _$ClimbingSessionImpl(
      {required this.id,
      required this.userId,
      this.areaId,
      required this.date,
      this.weather,
      this.temperature,
      this.notes,
      required this.createdAt});

  factory _$ClimbingSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClimbingSessionImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String? areaId;
  @override
  final DateTime date;
  @override
  final String? weather;
  @override
  final int? temperature;
  @override
  final String? notes;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'ClimbingSession(id: $id, userId: $userId, areaId: $areaId, date: $date, weather: $weather, temperature: $temperature, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClimbingSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.areaId, areaId) || other.areaId == areaId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, areaId, date,
      weather, temperature, notes, createdAt);

  /// Create a copy of ClimbingSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClimbingSessionImplCopyWith<_$ClimbingSessionImpl> get copyWith =>
      __$$ClimbingSessionImplCopyWithImpl<_$ClimbingSessionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClimbingSessionImplToJson(
      this,
    );
  }
}

abstract class _ClimbingSession implements ClimbingSession {
  const factory _ClimbingSession(
      {required final String id,
      required final String userId,
      final String? areaId,
      required final DateTime date,
      final String? weather,
      final int? temperature,
      final String? notes,
      required final DateTime createdAt}) = _$ClimbingSessionImpl;

  factory _ClimbingSession.fromJson(Map<String, dynamic> json) =
      _$ClimbingSessionImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String? get areaId;
  @override
  DateTime get date;
  @override
  String? get weather;
  @override
  int? get temperature;
  @override
  String? get notes;
  @override
  DateTime get createdAt;

  /// Create a copy of ClimbingSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClimbingSessionImplCopyWith<_$ClimbingSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
