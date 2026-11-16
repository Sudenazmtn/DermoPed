import 'package:easy_localization/easy_localization.dart';

/// Bir DermoPed sınıfının arayüzde gösterilen bilgileri. Alanlar çeviri
/// anahtarıdır; bilinmeyen sınıfta `nameKey` boştur ve ham anahtar gösterilir.
class ConditionInfo {
  final String key;
  final String nameKey;
  final String subtitleKey;
  final List<String> tagKeys;
  final List<String> lookKeys;

  const ConditionInfo({
    required this.key,
    required this.nameKey,
    required this.subtitleKey,
    required this.tagKeys,
    required this.lookKeys,
  });

  String get name => nameKey.isEmpty ? key : nameKey.tr();
  String get subtitle => subtitleKey.isEmpty ? '' : subtitleKey.tr();
  List<String> get tags => [for (final k in tagKeys) k.tr()];
  List<String> get looks => [for (final k in lookKeys) k.tr()];
}
