// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'camera_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CameraState {

 ViewStatus get status;/// Açık kamera; kapalıyken null.
 CameraController? get controller; bool get front;/// Ön / arka kamera arasında geçilebiliyor mu.
 bool get canSwitch; String? get errorMessage;
/// Create a copy of CameraState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraStateCopyWith<CameraState> get copyWith => _$CameraStateCopyWithImpl<CameraState>(this as CameraState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CameraState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.controller, _this.controller) || other.controller == _this.controller)&&(identical(other.front, _this.front) || other.front == _this.front)&&(identical(other.canSwitch, _this.canSwitch) || other.canSwitch == _this.canSwitch)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CameraState;
  return Object.hash(runtimeType,_this.status,_this.controller,_this.front,_this.canSwitch,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CameraState;
  return 'CameraState(status: ${_this.status}, controller: ${_this.controller}, front: ${_this.front}, canSwitch: ${_this.canSwitch}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CameraStateCopyWith<$Res>  {
  factory $CameraStateCopyWith(CameraState value, $Res Function(CameraState) _then) = _$CameraStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, CameraController? controller, bool front, bool canSwitch, String? errorMessage
});




}
/// @nodoc
class _$CameraStateCopyWithImpl<$Res>
    implements $CameraStateCopyWith<$Res> {
  _$CameraStateCopyWithImpl(this._self, this._then);

  final CameraState _self;
  final $Res Function(CameraState) _then;

/// Create a copy of CameraState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? controller = freezed,Object? front = null,Object? canSwitch = null,Object? errorMessage = freezed,}) {
  return _then(CameraState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as CameraController?,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as bool,canSwitch: null == canSwitch ? _self.canSwitch : canSwitch // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CameraState].
extension CameraStatePatterns on CameraState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CameraState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CameraState value)  $default,){
final _that = this;
switch (_that) {
case _CameraState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CameraState value)?  $default,){
final _that = this;
switch (_that) {
case _CameraState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  CameraController? controller,  bool front,  bool canSwitch,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraState() when $default != null:
return $default(_that.status,_that.controller,_that.front,_that.canSwitch,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  CameraController? controller,  bool front,  bool canSwitch,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CameraState():
return $default(_that.status,_that.controller,_that.front,_that.canSwitch,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  CameraController? controller,  bool front,  bool canSwitch,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CameraState() when $default != null:
return $default(_that.status,_that.controller,_that.front,_that.canSwitch,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CameraState implements CameraState {
  const _CameraState({this.status = ViewStatus.initial, this.controller, this.front = false, this.canSwitch = false, this.errorMessage});
  

@override@JsonKey() final  ViewStatus status;
/// Açık kamera; kapalıyken null.
@override final  CameraController? controller;
@override@JsonKey() final  bool front;
/// Ön / arka kamera arasında geçilebiliyor mu.
@override@JsonKey() final  bool canSwitch;
@override final  String? errorMessage;

/// Create a copy of CameraState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CameraStateCopyWith<_CameraState> get copyWith => __$CameraStateCopyWithImpl<_CameraState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraState&&(identical(other.status, status) || other.status == status)&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.front, front) || other.front == front)&&(identical(other.canSwitch, canSwitch) || other.canSwitch == canSwitch)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,controller,front,canSwitch,errorMessage);
}

@override
String toString() {
    return 'CameraState(status: $status, controller: $controller, front: $front, canSwitch: $canSwitch, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CameraStateCopyWith<$Res> implements $CameraStateCopyWith<$Res> {
  factory _$CameraStateCopyWith(_CameraState value, $Res Function(_CameraState) _then) = __$CameraStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, CameraController? controller, bool front, bool canSwitch, String? errorMessage
});




}
/// @nodoc
class __$CameraStateCopyWithImpl<$Res>
    implements _$CameraStateCopyWith<$Res> {
  __$CameraStateCopyWithImpl(this._self, this._then);

  final _CameraState _self;
  final $Res Function(_CameraState) _then;

/// Create a copy of CameraState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? controller = freezed,Object? front = null,Object? canSwitch = null,Object? errorMessage = freezed,}) {
  return _then(_CameraState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as CameraController?,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as bool,canSwitch: null == canSwitch ? _self.canSwitch : canSwitch // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
