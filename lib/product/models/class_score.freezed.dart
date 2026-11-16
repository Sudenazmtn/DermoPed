// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_score.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClassScore {

@JsonKey(name: 'class') String get key; double get prob;
/// Create a copy of ClassScore
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassScoreCopyWith<ClassScore> get copyWith => _$ClassScoreCopyWithImpl<ClassScore>(this as ClassScore, _$identity);

  /// Serializes this ClassScore to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClassScore;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassScore&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.prob, _this.prob) || other.prob == _this.prob));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClassScore;
  return Object.hash(runtimeType,_this.key,_this.prob);
}

@override
String toString() {
  final _this = this as ClassScore;
  return 'ClassScore(key: ${_this.key}, prob: ${_this.prob})';
}


}

/// @nodoc
abstract mixin class $ClassScoreCopyWith<$Res>  {
  factory $ClassScoreCopyWith(ClassScore value, $Res Function(ClassScore) _then) = _$ClassScoreCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'class') String key, double prob
});




}
/// @nodoc
class _$ClassScoreCopyWithImpl<$Res>
    implements $ClassScoreCopyWith<$Res> {
  _$ClassScoreCopyWithImpl(this._self, this._then);

  final ClassScore _self;
  final $Res Function(ClassScore) _then;

/// Create a copy of ClassScore
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? prob = null,}) {
  return _then(ClassScore(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,prob: null == prob ? _self.prob : prob // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ClassScore].
extension ClassScorePatterns on ClassScore {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassScore value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassScore() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassScore value)  $default,){
final _that = this;
switch (_that) {
case _ClassScore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassScore value)?  $default,){
final _that = this;
switch (_that) {
case _ClassScore() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'class')  String key,  double prob)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassScore() when $default != null:
return $default(_that.key,_that.prob);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'class')  String key,  double prob)  $default,) {final _that = this;
switch (_that) {
case _ClassScore():
return $default(_that.key,_that.prob);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'class')  String key,  double prob)?  $default,) {final _that = this;
switch (_that) {
case _ClassScore() when $default != null:
return $default(_that.key,_that.prob);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClassScore extends ClassScore {
  const _ClassScore({@JsonKey(name: 'class') required this.key, required this.prob}): super._();
  factory _ClassScore.fromJson(Map<String, dynamic> json) => _$ClassScoreFromJson(json);

@override@JsonKey(name: 'class') final  String key;
@override final  double prob;

/// Create a copy of ClassScore
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassScoreCopyWith<_ClassScore> get copyWith => __$ClassScoreCopyWithImpl<_ClassScore>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClassScoreToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassScore&&(identical(other.key, key) || other.key == key)&&(identical(other.prob, prob) || other.prob == prob));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,prob);
}

@override
String toString() {
    return 'ClassScore(key: $key, prob: $prob)';
}


}

/// @nodoc
abstract mixin class _$ClassScoreCopyWith<$Res> implements $ClassScoreCopyWith<$Res> {
  factory _$ClassScoreCopyWith(_ClassScore value, $Res Function(_ClassScore) _then) = __$ClassScoreCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'class') String key, double prob
});




}
/// @nodoc
class __$ClassScoreCopyWithImpl<$Res>
    implements _$ClassScoreCopyWith<$Res> {
  __$ClassScoreCopyWithImpl(this._self, this._then);

  final _ClassScore _self;
  final $Res Function(_ClassScore) _then;

/// Create a copy of ClassScore
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? prob = null,}) {
  return _then(_ClassScore(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,prob: null == prob ? _self.prob : prob // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
