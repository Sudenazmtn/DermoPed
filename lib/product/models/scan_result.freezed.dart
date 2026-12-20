// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanResult {

 Uint8List get imageBytes; List<ClassScore> get top3; QualityReport get quality; DateTime get time;/// İlk fotoğrafın ısı haritası (PNG). Sunucu göndermezse null.
 Uint8List? get heatmap;/// Mock moddan gelen örnek sonuç; arayüzde "örnek veri" etiketi gösterilir.
 bool get isSample;/// Modelin en yüksek olasılığı düşük; sonuç ekranı "emin değil" der.
 bool get isUncertain;/// Sonucun kaç fotoğrafın ortalaması olduğu.
 int get photoCount;/// İlk fotoğraf dışında eklenenler; eski kayıtlarda boştur.
 List<Uint8List> get extraImages;
/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanResultCopyWith<ScanResult> get copyWith => _$ScanResultCopyWithImpl<ScanResult>(this as ScanResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanResult&&const DeepCollectionEquality().equals(other.imageBytes, _this.imageBytes)&&const DeepCollectionEquality().equals(other.top3, _this.top3)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.time, _this.time) || other.time == _this.time)&&const DeepCollectionEquality().equals(other.heatmap, _this.heatmap)&&(identical(other.isSample, _this.isSample) || other.isSample == _this.isSample)&&(identical(other.isUncertain, _this.isUncertain) || other.isUncertain == _this.isUncertain)&&(identical(other.photoCount, _this.photoCount) || other.photoCount == _this.photoCount)&&const DeepCollectionEquality().equals(other.extraImages, _this.extraImages));
}


@override
int get hashCode {
  final _this = this as ScanResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.imageBytes),const DeepCollectionEquality().hash(_this.top3),_this.quality,_this.time,const DeepCollectionEquality().hash(_this.heatmap),_this.isSample,_this.isUncertain,_this.photoCount,const DeepCollectionEquality().hash(_this.extraImages));
}

@override
String toString() {
  final _this = this as ScanResult;
  return 'ScanResult(imageBytes: ${_this.imageBytes}, top3: ${_this.top3}, quality: ${_this.quality}, time: ${_this.time}, heatmap: ${_this.heatmap}, isSample: ${_this.isSample}, isUncertain: ${_this.isUncertain}, photoCount: ${_this.photoCount}, extraImages: ${_this.extraImages})';
}


}

/// @nodoc
abstract mixin class $ScanResultCopyWith<$Res>  {
  factory $ScanResultCopyWith(ScanResult value, $Res Function(ScanResult) _then) = _$ScanResultCopyWithImpl;
@useResult
$Res call({
 Uint8List imageBytes, List<ClassScore> top3, QualityReport quality, DateTime time, Uint8List? heatmap, bool isSample, bool isUncertain, int photoCount, List<Uint8List> extraImages
});


$QualityReportCopyWith<$Res> get quality;

}
/// @nodoc
class _$ScanResultCopyWithImpl<$Res>
    implements $ScanResultCopyWith<$Res> {
  _$ScanResultCopyWithImpl(this._self, this._then);

  final ScanResult _self;
  final $Res Function(ScanResult) _then;

/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageBytes = null,Object? top3 = null,Object? quality = null,Object? time = null,Object? heatmap = freezed,Object? isSample = null,Object? isUncertain = null,Object? photoCount = null,Object? extraImages = null,}) {
  return _then(ScanResult(
imageBytes: null == imageBytes ? _self.imageBytes : imageBytes // ignore: cast_nullable_to_non_nullable
as Uint8List,top3: null == top3 ? _self.top3 : top3 // ignore: cast_nullable_to_non_nullable
as List<ClassScore>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as QualityReport,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,heatmap: freezed == heatmap ? _self.heatmap : heatmap // ignore: cast_nullable_to_non_nullable
as Uint8List?,isSample: null == isSample ? _self.isSample : isSample // ignore: cast_nullable_to_non_nullable
as bool,isUncertain: null == isUncertain ? _self.isUncertain : isUncertain // ignore: cast_nullable_to_non_nullable
as bool,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,extraImages: null == extraImages ? _self.extraImages : extraImages // ignore: cast_nullable_to_non_nullable
as List<Uint8List>,
  ));
}
/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QualityReportCopyWith<$Res> get quality {
  
  return $QualityReportCopyWith<$Res>(_self.quality, (value) {
    return _then(_self.copyWith(quality: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScanResult].
extension ScanResultPatterns on ScanResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanResult value)  $default,){
final _that = this;
switch (_that) {
case _ScanResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanResult value)?  $default,){
final _that = this;
switch (_that) {
case _ScanResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List imageBytes,  List<ClassScore> top3,  QualityReport quality,  DateTime time,  Uint8List? heatmap,  bool isSample,  bool isUncertain,  int photoCount,  List<Uint8List> extraImages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanResult() when $default != null:
return $default(_that.imageBytes,_that.top3,_that.quality,_that.time,_that.heatmap,_that.isSample,_that.isUncertain,_that.photoCount,_that.extraImages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List imageBytes,  List<ClassScore> top3,  QualityReport quality,  DateTime time,  Uint8List? heatmap,  bool isSample,  bool isUncertain,  int photoCount,  List<Uint8List> extraImages)  $default,) {final _that = this;
switch (_that) {
case _ScanResult():
return $default(_that.imageBytes,_that.top3,_that.quality,_that.time,_that.heatmap,_that.isSample,_that.isUncertain,_that.photoCount,_that.extraImages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List imageBytes,  List<ClassScore> top3,  QualityReport quality,  DateTime time,  Uint8List? heatmap,  bool isSample,  bool isUncertain,  int photoCount,  List<Uint8List> extraImages)?  $default,) {final _that = this;
switch (_that) {
case _ScanResult() when $default != null:
return $default(_that.imageBytes,_that.top3,_that.quality,_that.time,_that.heatmap,_that.isSample,_that.isUncertain,_that.photoCount,_that.extraImages);case _:
  return null;

}
}

}

/// @nodoc


class _ScanResult extends ScanResult {
  const _ScanResult({required this.imageBytes, required  List<ClassScore> top3, required this.quality, required this.time, this.heatmap, this.isSample = false, this.isUncertain = false, this.photoCount = 1,  List<Uint8List> extraImages = const <Uint8List>[]}): _top3 = top3,_extraImages = extraImages,super._();
  

@override final  Uint8List imageBytes;
 final  List<ClassScore> _top3;
@override List<ClassScore> get top3 {
  if (_top3 is EqualUnmodifiableListView) return _top3;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_top3);
}

@override final  QualityReport quality;
@override final  DateTime time;
/// İlk fotoğrafın ısı haritası (PNG). Sunucu göndermezse null.
@override final  Uint8List? heatmap;
/// Mock moddan gelen örnek sonuç; arayüzde "örnek veri" etiketi gösterilir.
@override@JsonKey() final  bool isSample;
/// Modelin en yüksek olasılığı düşük; sonuç ekranı "emin değil" der.
@override@JsonKey() final  bool isUncertain;
/// Sonucun kaç fotoğrafın ortalaması olduğu.
@override@JsonKey() final  int photoCount;
/// İlk fotoğraf dışında eklenenler; eski kayıtlarda boştur.
 final  List<Uint8List> _extraImages;
/// İlk fotoğraf dışında eklenenler; eski kayıtlarda boştur.
@override@JsonKey() List<Uint8List> get extraImages {
  if (_extraImages is EqualUnmodifiableListView) return _extraImages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extraImages);
}


/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanResultCopyWith<_ScanResult> get copyWith => __$ScanResultCopyWithImpl<_ScanResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanResult&&const DeepCollectionEquality().equals(other.imageBytes, imageBytes)&&const DeepCollectionEquality().equals(other.top3, _top3)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.time, time) || other.time == time)&&const DeepCollectionEquality().equals(other.heatmap, heatmap)&&(identical(other.isSample, isSample) || other.isSample == isSample)&&(identical(other.isUncertain, isUncertain) || other.isUncertain == isUncertain)&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other.extraImages, _extraImages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(imageBytes),const DeepCollectionEquality().hash(_top3),quality,time,const DeepCollectionEquality().hash(heatmap),isSample,isUncertain,photoCount,const DeepCollectionEquality().hash(_extraImages));
}

@override
String toString() {
    return 'ScanResult(imageBytes: $imageBytes, top3: $top3, quality: $quality, time: $time, heatmap: $heatmap, isSample: $isSample, isUncertain: $isUncertain, photoCount: $photoCount, extraImages: $extraImages)';
}


}

/// @nodoc
abstract mixin class _$ScanResultCopyWith<$Res> implements $ScanResultCopyWith<$Res> {
  factory _$ScanResultCopyWith(_ScanResult value, $Res Function(_ScanResult) _then) = __$ScanResultCopyWithImpl;
@override @useResult
$Res call({
 Uint8List imageBytes, List<ClassScore> top3, QualityReport quality, DateTime time, Uint8List? heatmap, bool isSample, bool isUncertain, int photoCount, List<Uint8List> extraImages
});


@override $QualityReportCopyWith<$Res> get quality;

}
/// @nodoc
class __$ScanResultCopyWithImpl<$Res>
    implements _$ScanResultCopyWith<$Res> {
  __$ScanResultCopyWithImpl(this._self, this._then);

  final _ScanResult _self;
  final $Res Function(_ScanResult) _then;

/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageBytes = null,Object? top3 = null,Object? quality = null,Object? time = null,Object? heatmap = freezed,Object? isSample = null,Object? isUncertain = null,Object? photoCount = null,Object? extraImages = null,}) {
  return _then(_ScanResult(
imageBytes: null == imageBytes ? _self.imageBytes : imageBytes // ignore: cast_nullable_to_non_nullable
as Uint8List,top3: null == top3 ? _self._top3 : top3 // ignore: cast_nullable_to_non_nullable
as List<ClassScore>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as QualityReport,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,heatmap: freezed == heatmap ? _self.heatmap : heatmap // ignore: cast_nullable_to_non_nullable
as Uint8List?,isSample: null == isSample ? _self.isSample : isSample // ignore: cast_nullable_to_non_nullable
as bool,isUncertain: null == isUncertain ? _self.isUncertain : isUncertain // ignore: cast_nullable_to_non_nullable
as bool,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,extraImages: null == extraImages ? _self._extraImages : extraImages // ignore: cast_nullable_to_non_nullable
as List<Uint8List>,
  ));
}

/// Create a copy of ScanResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QualityReportCopyWith<$Res> get quality {
  
  return $QualityReportCopyWith<$Res>(_self.quality, (value) {
    return _then(_self.copyWith(quality: value));
  });
}
}

// dart format on
