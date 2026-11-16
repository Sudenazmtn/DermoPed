// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CaptureState {

 ViewStatus get status; bool get frontCamera;/// Son analiz edilen fotoğraf; önizlemede kalite durumuyla gösterilir.
 ScanResult? get last;/// Yeni biten analiz; view bunu görünce ilgili ekrana gider ve tüketir.
 ScanResult? get pending; String? get errorMessage;
/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptureStateCopyWith<CaptureState> get copyWith => _$CaptureStateCopyWithImpl<CaptureState>(this as CaptureState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CaptureState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.frontCamera, _this.frontCamera) || other.frontCamera == _this.frontCamera)&&(identical(other.last, _this.last) || other.last == _this.last)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CaptureState;
  return Object.hash(runtimeType,_this.status,_this.frontCamera,_this.last,_this.pending,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CaptureState;
  return 'CaptureState(status: ${_this.status}, frontCamera: ${_this.frontCamera}, last: ${_this.last}, pending: ${_this.pending}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CaptureStateCopyWith<$Res>  {
  factory $CaptureStateCopyWith(CaptureState value, $Res Function(CaptureState) _then) = _$CaptureStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, bool frontCamera, ScanResult? last, ScanResult? pending, String? errorMessage
});


$ScanResultCopyWith<$Res>? get last;$ScanResultCopyWith<$Res>? get pending;

}
/// @nodoc
class _$CaptureStateCopyWithImpl<$Res>
    implements $CaptureStateCopyWith<$Res> {
  _$CaptureStateCopyWithImpl(this._self, this._then);

  final CaptureState _self;
  final $Res Function(CaptureState) _then;

/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? frontCamera = null,Object? last = freezed,Object? pending = freezed,Object? errorMessage = freezed,}) {
  return _then(CaptureState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,frontCamera: null == frontCamera ? _self.frontCamera : frontCamera // ignore: cast_nullable_to_non_nullable
as bool,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as ScanResult?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as ScanResult?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanResultCopyWith<$Res>? get last {
    if (_self.last == null) {
    return null;
  }

  return $ScanResultCopyWith<$Res>(_self.last!, (value) {
    return _then(_self.copyWith(last: value));
  });
}/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanResultCopyWith<$Res>? get pending {
    if (_self.pending == null) {
    return null;
  }

  return $ScanResultCopyWith<$Res>(_self.pending!, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// Adds pattern-matching-related methods to [CaptureState].
extension CaptureStatePatterns on CaptureState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptureState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptureState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptureState value)  $default,){
final _that = this;
switch (_that) {
case _CaptureState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptureState value)?  $default,){
final _that = this;
switch (_that) {
case _CaptureState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  bool frontCamera,  ScanResult? last,  ScanResult? pending,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptureState() when $default != null:
return $default(_that.status,_that.frontCamera,_that.last,_that.pending,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  bool frontCamera,  ScanResult? last,  ScanResult? pending,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CaptureState():
return $default(_that.status,_that.frontCamera,_that.last,_that.pending,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  bool frontCamera,  ScanResult? last,  ScanResult? pending,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CaptureState() when $default != null:
return $default(_that.status,_that.frontCamera,_that.last,_that.pending,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CaptureState implements CaptureState {
  const _CaptureState({this.status = ViewStatus.initial, this.frontCamera = false, this.last, this.pending, this.errorMessage});
  

@override@JsonKey() final  ViewStatus status;
@override@JsonKey() final  bool frontCamera;
/// Son analiz edilen fotoğraf; önizlemede kalite durumuyla gösterilir.
@override final  ScanResult? last;
/// Yeni biten analiz; view bunu görünce ilgili ekrana gider ve tüketir.
@override final  ScanResult? pending;
@override final  String? errorMessage;

/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptureStateCopyWith<_CaptureState> get copyWith => __$CaptureStateCopyWithImpl<_CaptureState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptureState&&(identical(other.status, status) || other.status == status)&&(identical(other.frontCamera, frontCamera) || other.frontCamera == frontCamera)&&(identical(other.last, last) || other.last == last)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,frontCamera,last,pending,errorMessage);
}

@override
String toString() {
    return 'CaptureState(status: $status, frontCamera: $frontCamera, last: $last, pending: $pending, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CaptureStateCopyWith<$Res> implements $CaptureStateCopyWith<$Res> {
  factory _$CaptureStateCopyWith(_CaptureState value, $Res Function(_CaptureState) _then) = __$CaptureStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, bool frontCamera, ScanResult? last, ScanResult? pending, String? errorMessage
});


@override $ScanResultCopyWith<$Res>? get last;@override $ScanResultCopyWith<$Res>? get pending;

}
/// @nodoc
class __$CaptureStateCopyWithImpl<$Res>
    implements _$CaptureStateCopyWith<$Res> {
  __$CaptureStateCopyWithImpl(this._self, this._then);

  final _CaptureState _self;
  final $Res Function(_CaptureState) _then;

/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? frontCamera = null,Object? last = freezed,Object? pending = freezed,Object? errorMessage = freezed,}) {
  return _then(_CaptureState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,frontCamera: null == frontCamera ? _self.frontCamera : frontCamera // ignore: cast_nullable_to_non_nullable
as bool,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as ScanResult?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as ScanResult?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanResultCopyWith<$Res>? get last {
    if (_self.last == null) {
    return null;
  }

  return $ScanResultCopyWith<$Res>(_self.last!, (value) {
    return _then(_self.copyWith(last: value));
  });
}/// Create a copy of CaptureState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanResultCopyWith<$Res>? get pending {
    if (_self.pending == null) {
    return null;
  }

  return $ScanResultCopyWith<$Res>(_self.pending!, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}

// dart format on
