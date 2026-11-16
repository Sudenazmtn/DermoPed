// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quality_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QualityReport {

@JsonKey(name: 'brightness_ok') bool get brightnessOk;@JsonKey(name: 'sharpness_ok') bool get sharpnessOk;@JsonKey(name: 'contrast_ok') bool get contrastOk;
/// Create a copy of QualityReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QualityReportCopyWith<QualityReport> get copyWith => _$QualityReportCopyWithImpl<QualityReport>(this as QualityReport, _$identity);

  /// Serializes this QualityReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QualityReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QualityReport&&(identical(other.brightnessOk, _this.brightnessOk) || other.brightnessOk == _this.brightnessOk)&&(identical(other.sharpnessOk, _this.sharpnessOk) || other.sharpnessOk == _this.sharpnessOk)&&(identical(other.contrastOk, _this.contrastOk) || other.contrastOk == _this.contrastOk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QualityReport;
  return Object.hash(runtimeType,_this.brightnessOk,_this.sharpnessOk,_this.contrastOk);
}

@override
String toString() {
  final _this = this as QualityReport;
  return 'QualityReport(brightnessOk: ${_this.brightnessOk}, sharpnessOk: ${_this.sharpnessOk}, contrastOk: ${_this.contrastOk})';
}


}

/// @nodoc
abstract mixin class $QualityReportCopyWith<$Res>  {
  factory $QualityReportCopyWith(QualityReport value, $Res Function(QualityReport) _then) = _$QualityReportCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'brightness_ok') bool brightnessOk,@JsonKey(name: 'sharpness_ok') bool sharpnessOk,@JsonKey(name: 'contrast_ok') bool contrastOk
});




}
/// @nodoc
class _$QualityReportCopyWithImpl<$Res>
    implements $QualityReportCopyWith<$Res> {
  _$QualityReportCopyWithImpl(this._self, this._then);

  final QualityReport _self;
  final $Res Function(QualityReport) _then;

/// Create a copy of QualityReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brightnessOk = null,Object? sharpnessOk = null,Object? contrastOk = null,}) {
  return _then(QualityReport(
brightnessOk: null == brightnessOk ? _self.brightnessOk : brightnessOk // ignore: cast_nullable_to_non_nullable
as bool,sharpnessOk: null == sharpnessOk ? _self.sharpnessOk : sharpnessOk // ignore: cast_nullable_to_non_nullable
as bool,contrastOk: null == contrastOk ? _self.contrastOk : contrastOk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QualityReport].
extension QualityReportPatterns on QualityReport {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QualityReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QualityReport() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QualityReport value)  $default,){
final _that = this;
switch (_that) {
case _QualityReport():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QualityReport value)?  $default,){
final _that = this;
switch (_that) {
case _QualityReport() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'brightness_ok')  bool brightnessOk, @JsonKey(name: 'sharpness_ok')  bool sharpnessOk, @JsonKey(name: 'contrast_ok')  bool contrastOk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QualityReport() when $default != null:
return $default(_that.brightnessOk,_that.sharpnessOk,_that.contrastOk);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'brightness_ok')  bool brightnessOk, @JsonKey(name: 'sharpness_ok')  bool sharpnessOk, @JsonKey(name: 'contrast_ok')  bool contrastOk)  $default,) {final _that = this;
switch (_that) {
case _QualityReport():
return $default(_that.brightnessOk,_that.sharpnessOk,_that.contrastOk);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'brightness_ok')  bool brightnessOk, @JsonKey(name: 'sharpness_ok')  bool sharpnessOk, @JsonKey(name: 'contrast_ok')  bool contrastOk)?  $default,) {final _that = this;
switch (_that) {
case _QualityReport() when $default != null:
return $default(_that.brightnessOk,_that.sharpnessOk,_that.contrastOk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QualityReport extends QualityReport {
  const _QualityReport({@JsonKey(name: 'brightness_ok') this.brightnessOk = true, @JsonKey(name: 'sharpness_ok') this.sharpnessOk = true, @JsonKey(name: 'contrast_ok') this.contrastOk = true}): super._();
  factory _QualityReport.fromJson(Map<String, dynamic> json) => _$QualityReportFromJson(json);

@override@JsonKey(name: 'brightness_ok') final  bool brightnessOk;
@override@JsonKey(name: 'sharpness_ok') final  bool sharpnessOk;
@override@JsonKey(name: 'contrast_ok') final  bool contrastOk;

/// Create a copy of QualityReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QualityReportCopyWith<_QualityReport> get copyWith => __$QualityReportCopyWithImpl<_QualityReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QualityReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QualityReport&&(identical(other.brightnessOk, brightnessOk) || other.brightnessOk == brightnessOk)&&(identical(other.sharpnessOk, sharpnessOk) || other.sharpnessOk == sharpnessOk)&&(identical(other.contrastOk, contrastOk) || other.contrastOk == contrastOk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brightnessOk,sharpnessOk,contrastOk);
}

@override
String toString() {
    return 'QualityReport(brightnessOk: $brightnessOk, sharpnessOk: $sharpnessOk, contrastOk: $contrastOk)';
}


}

/// @nodoc
abstract mixin class _$QualityReportCopyWith<$Res> implements $QualityReportCopyWith<$Res> {
  factory _$QualityReportCopyWith(_QualityReport value, $Res Function(_QualityReport) _then) = __$QualityReportCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'brightness_ok') bool brightnessOk,@JsonKey(name: 'sharpness_ok') bool sharpnessOk,@JsonKey(name: 'contrast_ok') bool contrastOk
});




}
/// @nodoc
class __$QualityReportCopyWithImpl<$Res>
    implements _$QualityReportCopyWith<$Res> {
  __$QualityReportCopyWithImpl(this._self, this._then);

  final _QualityReport _self;
  final $Res Function(_QualityReport) _then;

/// Create a copy of QualityReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brightnessOk = null,Object? sharpnessOk = null,Object? contrastOk = null,}) {
  return _then(_QualityReport(
brightnessOk: null == brightnessOk ? _self.brightnessOk : brightnessOk // ignore: cast_nullable_to_non_nullable
as bool,sharpnessOk: null == sharpnessOk ? _self.sharpnessOk : sharpnessOk // ignore: cast_nullable_to_non_nullable
as bool,contrastOk: null == contrastOk ? _self.contrastOk : contrastOk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
