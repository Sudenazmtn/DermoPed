import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/enums/view_status.dart';

part 'capture_state.freezed.dart';

@freezed
abstract class CaptureState with _$CaptureState {
  const factory CaptureState({
    @Default(ViewStatus.initial) ViewStatus status,

    /// Henüz analiz edilmemiş fotoğraflar (aynı lekenin, en fazla
    /// `AppConstants.maxPhotos`).
    @Default(<Uint8List>[]) List<Uint8List> photos,

    /// Son analiz edilen fotoğraf; önizlemede kalite durumuyla gösterilir.
    ScanResult? last,

    /// Yeni biten analiz; view bunu görünce ilgili ekrana gider ve tüketir.
    ScanResult? pending,
    String? errorMessage,
  }) = _CaptureState;

  const CaptureState._();

  bool get hasPhotos => photos.isNotEmpty;

  bool get canAddPhoto => photos.length < AppConstants.maxPhotos;
}
