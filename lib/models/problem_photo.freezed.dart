// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'problem_photo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProblemPhoto _$ProblemPhotoFromJson(Map<String, dynamic> json) {
  return _ProblemPhoto.fromJson(json);
}

/// @nodoc
mixin _$ProblemPhoto {
  String get id => throw _privateConstructorUsedError;
  String get problemId => throw _privateConstructorUsedError;
  String get photoUrl => throw _privateConstructorUsedError;
  bool get isHero => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ProblemPhoto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemPhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemPhotoCopyWith<ProblemPhoto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemPhotoCopyWith<$Res> {
  factory $ProblemPhotoCopyWith(
          ProblemPhoto value, $Res Function(ProblemPhoto) then) =
      _$ProblemPhotoCopyWithImpl<$Res, ProblemPhoto>;
  @useResult
  $Res call(
      {String id,
      String problemId,
      String photoUrl,
      bool isHero,
      int sortOrder,
      DateTime createdAt});
}

/// @nodoc
class _$ProblemPhotoCopyWithImpl<$Res, $Val extends ProblemPhoto>
    implements $ProblemPhotoCopyWith<$Res> {
  _$ProblemPhotoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemPhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? problemId = null,
    Object? photoUrl = null,
    Object? isHero = null,
    Object? sortOrder = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      problemId: null == problemId
          ? _value.problemId
          : problemId // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: null == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String,
      isHero: null == isHero
          ? _value.isHero
          : isHero // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProblemPhotoImplCopyWith<$Res>
    implements $ProblemPhotoCopyWith<$Res> {
  factory _$$ProblemPhotoImplCopyWith(
          _$ProblemPhotoImpl value, $Res Function(_$ProblemPhotoImpl) then) =
      __$$ProblemPhotoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String problemId,
      String photoUrl,
      bool isHero,
      int sortOrder,
      DateTime createdAt});
}

/// @nodoc
class __$$ProblemPhotoImplCopyWithImpl<$Res>
    extends _$ProblemPhotoCopyWithImpl<$Res, _$ProblemPhotoImpl>
    implements _$$ProblemPhotoImplCopyWith<$Res> {
  __$$ProblemPhotoImplCopyWithImpl(
      _$ProblemPhotoImpl _value, $Res Function(_$ProblemPhotoImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProblemPhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? problemId = null,
    Object? photoUrl = null,
    Object? isHero = null,
    Object? sortOrder = null,
    Object? createdAt = null,
  }) {
    return _then(_$ProblemPhotoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      problemId: null == problemId
          ? _value.problemId
          : problemId // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: null == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String,
      isHero: null == isHero
          ? _value.isHero
          : isHero // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProblemPhotoImpl implements _ProblemPhoto {
  const _$ProblemPhotoImpl(
      {required this.id,
      required this.problemId,
      required this.photoUrl,
      required this.isHero,
      required this.sortOrder,
      required this.createdAt});

  factory _$ProblemPhotoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemPhotoImplFromJson(json);

  @override
  final String id;
  @override
  final String problemId;
  @override
  final String photoUrl;
  @override
  final bool isHero;
  @override
  final int sortOrder;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'ProblemPhoto(id: $id, problemId: $problemId, photoUrl: $photoUrl, isHero: $isHero, sortOrder: $sortOrder, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemPhotoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.problemId, problemId) ||
                other.problemId == problemId) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.isHero, isHero) || other.isHero == isHero) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, problemId, photoUrl, isHero, sortOrder, createdAt);

  /// Create a copy of ProblemPhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemPhotoImplCopyWith<_$ProblemPhotoImpl> get copyWith =>
      __$$ProblemPhotoImplCopyWithImpl<_$ProblemPhotoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemPhotoImplToJson(
      this,
    );
  }
}

abstract class _ProblemPhoto implements ProblemPhoto {
  const factory _ProblemPhoto(
      {required final String id,
      required final String problemId,
      required final String photoUrl,
      required final bool isHero,
      required final int sortOrder,
      required final DateTime createdAt}) = _$ProblemPhotoImpl;

  factory _ProblemPhoto.fromJson(Map<String, dynamic> json) =
      _$ProblemPhotoImpl.fromJson;

  @override
  String get id;
  @override
  String get problemId;
  @override
  String get photoUrl;
  @override
  bool get isHero;
  @override
  int get sortOrder;
  @override
  DateTime get createdAt;

  /// Create a copy of ProblemPhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemPhotoImplCopyWith<_$ProblemPhotoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
