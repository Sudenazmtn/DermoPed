import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../models/class_score.dart';
import '../models/quality_report.dart';
import '../models/scan_result.dart';
import '../utils/constants/app_constants.dart';
import '../utils/constants/app_durations.dart';
import '../utils/error/api_exception.dart';

/// Model sunucusuyla (FastAPI) konuşan katman; `http` yalnızca burada import edilir.
///
/// Beklenen sözleşme: POST /predict (multipart, "file" alanı fotoğraf başına bir kez) ->
/// {
///   "top3": [{"class": "chickenpox", "prob": 0.72}, ...],   // ortalama
///   "uncertain": false,          // opsiyonel, model emin değilse true
///   "photo_count": 3,            // opsiyonel
///   "quality": {"brightness_ok": true, "sharpness_ok": false, "contrast_ok": true},
///   "heatmap_png_base64": "..."   // opsiyonel, ilk fotoğrafın ısı haritası
/// }
class ApiService {
  static const List<ClassScore> _mockTop3 = [
    ClassScore(key: 'chickenpox', prob: 0.72),
    ClassScore(key: 'viral_exanthema', prob: 0.18),
    ClassScore(key: 'scabies', prob: 0.06),
  ];

  /// Aynı lekenin fotoğraflarını birlikte analiz eder. Isı haritası
  /// ilk fotoğrafa aittir; geçmişte de o görünür.
  Future<ScanResult> analyze(List<Uint8List> photos) async {
    if (AppConstants.useMock) return _mock(photos);

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('${AppConstants.baseUrl}${AppConstants.predictPath}'),
    );
    request.files.addAll([
      for (final photo in photos)
        http.MultipartFile.fromBytes(
          AppConstants.uploadFieldName,
          photo,
          filename: AppConstants.uploadFileName,
        ),
    ]);
    final response = await http.Response.fromStream(
      await request.send().timeout(AppDurations.apiTimeout),
    ).timeout(AppDurations.apiTimeout);
    if (response.statusCode != AppConstants.httpOk) {
      throw ApiException(response.statusCode);
    }

    final json =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    return parse(
      photos.first,
      json,
      DateTime.now(),
    ).copyWith(extraImages: photos.sublist(1));
  }

  /// Sunucu cevabını [ScanResult]'a çevirir. Bozuk cevapta FormatException.
  static ScanResult parse(
    Uint8List imageBytes,
    Map<String, dynamic> json,
    DateTime time,
  ) {
    final rawTop = json['top3'];
    if (rawTop is! List || rawTop.isEmpty) {
      throw const FormatException('top3 eksik ya da boş');
    }
    final top3 = [
      for (final e in rawTop) ClassScore.fromJson(e as Map<String, dynamic>),
    ]..sort((a, b) => b.prob.compareTo(a.prob));
    final quality = json['quality'] as Map<String, dynamic>?;
    final heatmap = json['heatmap_png_base64'] as String?;

    return ScanResult(
      imageBytes: imageBytes,
      top3: top3,
      quality: quality == null
          ? const QualityReport()
          : QualityReport.fromJson(quality),
      heatmap: heatmap == null ? null : base64Decode(heatmap),
      time: time,
      isUncertain: json['uncertain'] as bool? ?? false,
      photoCount: json['photo_count'] as int? ?? 1,
    );
  }

  Future<ScanResult> _mock(List<Uint8List> photos) async {
    await Future<void>.delayed(AppDurations.mockDelay);
    final imageBytes = photos.first;
    return ScanResult(
      imageBytes: imageBytes,
      top3: _mockTop3,
      // Demo: kalite ekranını da görebilmek için bazı fotoğraflar "bulanık" sayılır.
      quality: QualityReport(sharpnessOk: imageBytes.length.isEven),
      time: DateTime.now(),
      isSample: true,
      photoCount: photos.length,
      extraImages: photos.sublist(1),
    );
  }
}
