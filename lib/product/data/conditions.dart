import '../init/localization/locale_keys.g.dart';
import '../models/condition_info.dart';

/// 9 DermoPed sınıfı. Anahtarlar veri setindeki klasör adlarıyla ve modelin
/// sınıf adlarıyla aynı olmalı; metinler assets/locales üzerinden gelir.
const List<ConditionInfo> allConditions = [
  ConditionInfo(
    key: 'chickenpox',
    nameKey: LocaleKeys.condition_chickenpoxName,
    subtitleKey: LocaleKeys.condition_chickenpoxSubtitle,
    tagKeys: [LocaleKeys.tag_viral, LocaleKeys.tag_contagious],
    lookKeys: [
      LocaleKeys.condition_chickenpoxLook1,
      LocaleKeys.condition_chickenpoxLook2,
      LocaleKeys.condition_chickenpoxLook3,
    ],
  ),
  ConditionInfo(
    key: 'scabies',
    nameKey: LocaleKeys.condition_scabiesName,
    subtitleKey: LocaleKeys.condition_scabiesSubtitle,
    tagKeys: [LocaleKeys.tag_parasite, LocaleKeys.tag_contagious],
    lookKeys: [
      LocaleKeys.condition_scabiesLook1,
      LocaleKeys.condition_scabiesLook2,
      LocaleKeys.condition_scabiesLook3,
    ],
  ),
  ConditionInfo(
    key: 'pediculosis',
    nameKey: LocaleKeys.condition_pediculosisName,
    subtitleKey: LocaleKeys.condition_pediculosisSubtitle,
    tagKeys: [LocaleKeys.tag_parasite, LocaleKeys.tag_contagious],
    lookKeys: [
      LocaleKeys.condition_pediculosisLook1,
      LocaleKeys.condition_pediculosisLook2,
      LocaleKeys.condition_pediculosisLook3,
    ],
  ),
  ConditionInfo(
    key: 'urticaria',
    nameKey: LocaleKeys.condition_urticariaName,
    subtitleKey: LocaleKeys.condition_urticariaSubtitle,
    tagKeys: [LocaleKeys.tag_itchy, LocaleKeys.tag_transient],
    lookKeys: [
      LocaleKeys.condition_urticariaLook1,
      LocaleKeys.condition_urticariaLook2,
    ],
  ),
  ConditionInfo(
    key: 'viral_exanthema',
    nameKey: LocaleKeys.condition_viralExanthemaName,
    subtitleKey: LocaleKeys.condition_viralExanthemaSubtitle,
    tagKeys: [LocaleKeys.tag_viral],
    lookKeys: [
      LocaleKeys.condition_viralExanthemaLook1,
      LocaleKeys.condition_viralExanthemaLook2,
    ],
  ),
  ConditionInfo(
    key: 'iatrogenic_drug_induced_exanthema',
    nameKey: LocaleKeys.condition_drugExanthemaName,
    subtitleKey: LocaleKeys.condition_drugExanthemaSubtitle,
    tagKeys: [LocaleKeys.tag_drugRelated],
    lookKeys: [
      LocaleKeys.condition_drugExanthemaLook1,
      LocaleKeys.condition_drugExanthemaLook2,
    ],
  ),
  ConditionInfo(
    key: 'maculopapular_exanthema',
    nameKey: LocaleKeys.condition_maculopapularExanthemaName,
    subtitleKey: LocaleKeys.condition_maculopapularExanthemaSubtitle,
    tagKeys: [LocaleKeys.tag_rash],
    lookKeys: [
      LocaleKeys.condition_maculopapularExanthemaLook1,
      LocaleKeys.condition_maculopapularExanthemaLook2,
    ],
  ),
  ConditionInfo(
    key: 'morbilliform_exanthema',
    nameKey: LocaleKeys.condition_morbilliformExanthemaName,
    subtitleKey: LocaleKeys.condition_morbilliformExanthemaSubtitle,
    tagKeys: [LocaleKeys.tag_rash],
    lookKeys: [
      LocaleKeys.condition_morbilliformExanthemaLook1,
      LocaleKeys.condition_morbilliformExanthemaLook2,
    ],
  ),
  ConditionInfo(
    key: 'polymorphous_exanthema',
    nameKey: LocaleKeys.condition_polymorphousExanthemaName,
    subtitleKey: LocaleKeys.condition_polymorphousExanthemaSubtitle,
    tagKeys: [LocaleKeys.tag_rash],
    lookKeys: [
      LocaleKeys.condition_polymorphousExanthemaLook1,
      LocaleKeys.condition_polymorphousExanthemaLook2,
    ],
  ),
];

ConditionInfo conditionOf(String key) {
  for (final c in allConditions) {
    if (c.key == key) return c;
  }
  return ConditionInfo(
    key: key,
    nameKey: '',
    subtitleKey: '',
    tagKeys: const [],
    lookKeys: const [],
  );
}

/// Bilgi kartındaki "Modelimiz bu sınıfta" sayıları:
/// sınıf anahtarı -> [hasta, kullanılan görüntü, test F1].
/// Kaynak: `ml/results` (uygulamadaki model olan DINOv2-base + SVM,
/// hasta bazlı 3 fold'un test tahminleri birleştirilerek).
const Map<String, List<String>> modelStats = {
  'chickenpox': ['19', '1.395', '0,43'],
  'scabies': ['40', '3.333', '0,43'],
  'pediculosis': ['3', '108', '0,25'],
  'urticaria': ['75', '8.484', '0,69'],
  'viral_exanthema': ['52', '6.703', '0,43'],
  'iatrogenic_drug_induced_exanthema': ['11', '2.073', '0,25'],
  'maculopapular_exanthema': ['18', '2.244', '0,15'],
  'morbilliform_exanthema': ['4', '800', '0,19'],
  'polymorphous_exanthema': ['7', '1.256', '0,10'],
};
