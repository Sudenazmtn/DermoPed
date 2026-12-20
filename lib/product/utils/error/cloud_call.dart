import 'package:firebase_core/firebase_core.dart';

import '../constants/app_constants.dart';
import '../constants/app_durations.dart';

/// Firebase çağrıları internet yokken hiç bitmeyebilir; süre dolunca ağ
/// hatasına çevrilir.
extension CloudCall<T> on Future<T> {
  Future<T> orNetworkError() => timeout(
    AppDurations.cloudTimeout,
    onTimeout: () => throw FirebaseException(
      plugin: AppConstants.appTitle,
      code: AppConstants.networkErrorCode,
    ),
  );
}
