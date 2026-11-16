import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/models/scan_result.dart';
import '../../../product/utils/enums/view_status.dart';

part 'capture_state.freezed.dart';

@freezed
abstract class CaptureState with _$CaptureState {
  const factory CaptureState({
    @Default(ViewStatus.initial) ViewStatus status,
    @Default(false) bool frontCamera,

    /// Son analiz edilen fotoğraf; önizlemede kalite durumuyla gösterilir.
    ScanResult? last,

    /// Yeni biten analiz; view bunu görünce ilgili ekrana gider ve tüketir.
    ScanResult? pending,
    String? errorMessage,
  }) = _CaptureState;
}
