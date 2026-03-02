// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'problem.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Problem _$ProblemFromJson(Map<String, dynamic> json) {
  return _Problem.fromJson(json);
}

/// @nodoc
mixin _$Problem {
  String get id => throw _privateConstructorUsedError;
  String get boulderId => throw _privateConstructorUsedError;
  String get nameEn => throw _privateConstructorUsedError;
  String get nameZh => throw _privateConstructorUsedError;
  String? get descriptionEn => throw _privateConstructorUsedError;
  String? get descriptionZh => throw _privateConstructorUsedError;
  int get vGrade => throw _privateConstructorUsedError;
  String? get fontGrade => throw _privateConstructorUsedError;
  String? get startType => throw _privateConstructorUsedError;
  double? get starRating => throw _privateConstructorUsedError;
  String? get safetyNotesEn => throw _privateConstructorUsedError;
  String? get safetyNotesZh => throw _privateConstructorUsedError;
  String? get firstAscentName => throw _privateConstructorUsedError;
  DateTime? get firstAscentDate => throw _privateConstructorUsedError;
  String? get betaVideoUrl => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Problem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemCopyWith<Problem> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemCopyWith<$Res> {
  factory $ProblemCopyWith(Problem value, $Res Function(Problem) then) =
      _$ProblemCopyWithImpl<$Res, Problem>;
  @useResult
  $Res call(
      {String id,
      String boulderId,
      String nameEn,
      String nameZh,
      String? descriptionEn,
      String? descriptionZh,
      int vGrade,
      String? fontGrade,
      String? startType,
      double? starRating,
      String? safetyNotesEn,
      String? safetyNotesZh,
      String? firstAscentName,
      DateTime? firstAscentDate,
      String? betaVideoUrl,
      DateTime createdAt});
}

/// @nodoc
class _$ProblemCopyWithImpl<$Res, $Val extends Problem>
    implements $ProblemCopyWith<$Res> {
  _$ProblemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? boulderId = null,
    Object? nameEn = null,
    Object? nameZh = null,
    Object? descriptionEn = freezed,
    Object? descriptionZh = freezed,
    Object? vGrade = null,
    Object? fontGrade = freezed,
    Object? startType = freezed,
    Object? starRating = freezed,
    Object? safetyNotesEn = freezed,
    Object? safetyNotesZh = freezed,
    Object? firstAscentName = freezed,
    Object? firstAscentDate = freezed,
    Object? betaVideoUrl = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      boulderId: null == boulderId
          ? _value.boulderId
          : boulderId // ignore: cast_nullable_to_non_nullable
              as String,
      nameEn: null == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String,
      nameZh: null == nameZh
          ? _value.nameZh
          : nameZh // ignore: cast_nullable_to_non_nullable
              as String,
      descriptionEn: freezed == descriptionEn
          ? _value.descriptionEn
          : descriptionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionZh: freezed == descriptionZh
          ? _value.descriptionZh
          : descriptionZh // ignore: cast_nullable_to_non_nullable
              as String?,
      vGrade: null == vGrade
          ? _value.vGrade
          : vGrade // ignore: cast_nullable_to_non_nullable
              as int,
      fontGrade: freezed == fontGrade
          ? _value.fontGrade
          : fontGrade // ignore: cast_nullable_to_non_nullable
              as String?,
      startType: freezed == startType
          ? _value.startType
          : startType // ignore: cast_nullable_to_non_nullable
              as String?,
      starRating: freezed == starRating
          ? _value.starRating
          : starRating // ignore: cast_nullable_to_non_nullable
              as double?,
      safetyNotesEn: freezed == safetyNotesEn
          ? _value.safetyNotesEn
          : safetyNotesEn // ignore: cast_nullable_to_non_nullable
              as String?,
      safetyNotesZh: freezed == safetyNotesZh
          ? _value.safetyNotesZh
          : safetyNotesZh // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAscentName: freezed == firstAscentName
          ? _value.firstAscentName
          : firstAscentName // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAscentDate: freezed == firstAscentDate
          ? _value.firstAscentDate
          : firstAscentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      betaVideoUrl: freezed == betaVideoUrl
          ? _value.betaVideoUrl
          : betaVideoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProblemImplCopyWith<$Res> implements $ProblemCopyWith<$Res> {
  factory _$$ProblemImplCopyWith(
          _$ProblemImpl value, $Res Function(_$ProblemImpl) then) =
      __$$ProblemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String boulderId,
      String nameEn,
      String nameZh,
      String? descriptionEn,
      String? descriptionZh,
      int vGrade,
      String? fontGrade,
      String? startType,
      double? starRating,
      String? safetyNotesEn,
      String? safetyNotesZh,
      String? firstAscentName,
      DateTime? firstAscentDate,
      String? betaVideoUrl,
      DateTime createdAt});
}

/// @nodoc
class __$$ProblemImplCopyWithImpl<$Res>
    extends _$ProblemCopyWithImpl<$Res, _$ProblemImpl>
    implements _$$ProblemImplCopyWith<$Res> {
  __$$ProblemImplCopyWithImpl(
      _$ProblemImpl _value, $Res Function(_$ProblemImpl) _then)
      : super(_value, _then);

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? boulderId = null,
    Object? nameEn = null,
    Object? nameZh = null,
    Object? descriptionEn = freezed,
    Object? descriptionZh = freezed,
    Object? vGrade = null,
    Object? fontGrade = freezed,
    Object? startType = freezed,
    Object? starRating = freezed,
    Object? safetyNotesEn = freezed,
    Object? safetyNotesZh = freezed,
    Object? firstAscentName = freezed,
    Object? firstAscentDate = freezed,
    Object? betaVideoUrl = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$ProblemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      boulderId: null == boulderId
          ? _value.boulderId
          : boulderId // ignore: cast_nullable_to_non_nullable
              as String,
      nameEn: null == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String,
      nameZh: null == nameZh
          ? _value.nameZh
          : nameZh // ignore: cast_nullable_to_non_nullable
              as String,
      descriptionEn: freezed == descriptionEn
          ? _value.descriptionEn
          : descriptionEn // ignore: cast_nullable_to_non_nullable
              as String?,
      descriptionZh: freezed == descriptionZh
          ? _value.descriptionZh
          : descriptionZh // ignore: cast_nullable_to_non_nullable
              as String?,
      vGrade: null == vGrade
          ? _value.vGrade
          : vGrade // ignore: cast_nullable_to_non_nullable
              as int,
      fontGrade: freezed == fontGrade
          ? _value.fontGrade
          : fontGrade // ignore: cast_nullable_to_non_nullable
              as String?,
      startType: freezed == startType
          ? _value.startType
          : startType // ignore: cast_nullable_to_non_nullable
              as String?,
      starRating: freezed == starRating
          ? _value.starRating
          : starRating // ignore: cast_nullable_to_non_nullable
              as double?,
      safetyNotesEn: freezed == safetyNotesEn
          ? _value.safetyNotesEn
          : safetyNotesEn // ignore: cast_nullable_to_non_nullable
              as String?,
      safetyNotesZh: freezed == safetyNotesZh
          ? _value.safetyNotesZh
          : safetyNotesZh // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAscentName: freezed == firstAscentName
          ? _value.firstAscentName
          : firstAscentName // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAscentDate: freezed == firstAscentDate
          ? _value.firstAscentDate
          : firstAscentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      betaVideoUrl: freezed == betaVideoUrl
          ? _value.betaVideoUrl
          : betaVideoUrl // ignore: cast_nullable_to_non_nullable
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
class _$ProblemImpl implements _Problem {
  const _$ProblemImpl(
      {required this.id,
      required this.boulderId,
      required this.nameEn,
      required this.nameZh,
      this.descriptionEn,
      this.descriptionZh,
      required this.vGrade,
      this.fontGrade,
      this.startType,
      this.starRating,
      this.safetyNotesEn,
      this.safetyNotesZh,
      this.firstAscentName,
      this.firstAscentDate,
      this.betaVideoUrl,
      required this.createdAt});

  factory _$ProblemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemImplFromJson(json);

  @override
  final String id;
  @override
  final String boulderId;
  @override
  final String nameEn;
  @override
  final String nameZh;
  @override
  final String? descriptionEn;
  @override
  final String? descriptionZh;
  @override
  final int vGrade;
  @override
  final String? fontGrade;
  @override
  final String? startType;
  @override
  final double? starRating;
  @override
  final String? safetyNotesEn;
  @override
  final String? safetyNotesZh;
  @override
  final String? firstAscentName;
  @override
  final DateTime? firstAscentDate;
  @override
  final String? betaVideoUrl;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'Problem(id: $id, boulderId: $boulderId, nameEn: $nameEn, nameZh: $nameZh, descriptionEn: $descriptionEn, descriptionZh: $descriptionZh, vGrade: $vGrade, fontGrade: $fontGrade, startType: $startType, starRating: $starRating, safetyNotesEn: $safetyNotesEn, safetyNotesZh: $safetyNotesZh, firstAscentName: $firstAscentName, firstAscentDate: $firstAscentDate, betaVideoUrl: $betaVideoUrl, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.boulderId, boulderId) ||
                other.boulderId == boulderId) &&
            (identical(other.nameEn, nameEn) || other.nameEn == nameEn) &&
            (identical(other.nameZh, nameZh) || other.nameZh == nameZh) &&
            (identical(other.descriptionEn, descriptionEn) ||
                other.descriptionEn == descriptionEn) &&
            (identical(other.descriptionZh, descriptionZh) ||
                other.descriptionZh == descriptionZh) &&
            (identical(other.vGrade, vGrade) || other.vGrade == vGrade) &&
            (identical(other.fontGrade, fontGrade) ||
                other.fontGrade == fontGrade) &&
            (identical(other.startType, startType) ||
                other.startType == startType) &&
            (identical(other.starRating, starRating) ||
                other.starRating == starRating) &&
            (identical(other.safetyNotesEn, safetyNotesEn) ||
                other.safetyNotesEn == safetyNotesEn) &&
            (identical(other.safetyNotesZh, safetyNotesZh) ||
                other.safetyNotesZh == safetyNotesZh) &&
            (identical(other.firstAscentName, firstAscentName) ||
                other.firstAscentName == firstAscentName) &&
            (identical(other.firstAscentDate, firstAscentDate) ||
                other.firstAscentDate == firstAscentDate) &&
            (identical(other.betaVideoUrl, betaVideoUrl) ||
                other.betaVideoUrl == betaVideoUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      boulderId,
      nameEn,
      nameZh,
      descriptionEn,
      descriptionZh,
      vGrade,
      fontGrade,
      startType,
      starRating,
      safetyNotesEn,
      safetyNotesZh,
      firstAscentName,
      firstAscentDate,
      betaVideoUrl,
      createdAt);

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemImplCopyWith<_$ProblemImpl> get copyWith =>
      __$$ProblemImplCopyWithImpl<_$ProblemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemImplToJson(
      this,
    );
  }
}

abstract class _Problem implements Problem {
  const factory _Problem(
      {required final String id,
      required final String boulderId,
      required final String nameEn,
      required final String nameZh,
      final String? descriptionEn,
      final String? descriptionZh,
      required final int vGrade,
      final String? fontGrade,
      final String? startType,
      final double? starRating,
      final String? safetyNotesEn,
      final String? safetyNotesZh,
      final String? firstAscentName,
      final DateTime? firstAscentDate,
      final String? betaVideoUrl,
      required final DateTime createdAt}) = _$ProblemImpl;

  factory _Problem.fromJson(Map<String, dynamic> json) = _$ProblemImpl.fromJson;

  @override
  String get id;
  @override
  String get boulderId;
  @override
  String get nameEn;
  @override
  String get nameZh;
  @override
  String? get descriptionEn;
  @override
  String? get descriptionZh;
  @override
  int get vGrade;
  @override
  String? get fontGrade;
  @override
  String? get startType;
  @override
  double? get starRating;
  @override
  String? get safetyNotesEn;
  @override
  String? get safetyNotesZh;
  @override
  String? get firstAscentName;
  @override
  DateTime? get firstAscentDate;
  @override
  String? get betaVideoUrl;
  @override
  DateTime get createdAt;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemImplCopyWith<_$ProblemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
