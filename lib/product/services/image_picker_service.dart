import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

import '../utils/constants/app_constants.dart';

/// Kamera ve galeri erişimi; `image_picker` yalnızca burada import edilir.
class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  /// Kullanıcı seçimi iptal ederse null döner.
  Future<Uint8List?> pick(ImageSource source, {bool front = false}) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: AppConstants.imageMaxWidth.toDouble(),
      imageQuality: AppConstants.imageQuality,
      preferredCameraDevice: front ? CameraDevice.front : CameraDevice.rear,
    );
    return file?.readAsBytes();
  }
}
