import '../init/localization/locale_keys.g.dart';

/// Hukuki metin: başlık ve bölümler (bölüm başlığı, metni) anahtar olarak.
/// Aydınlatma metni ile açık rıza metni bilerek ayrıdır; birleştirilmez.
final class LegalText {
  final String titleKey;
  final List<(String, String)> sections;

  const LegalText({required this.titleKey, required this.sections});

  /// Bilgilendirme; onay istenmez.
  static const LegalText notice = LegalText(
    titleKey: LocaleKeys.legal_noticeTitle,
    sections: [
      (LocaleKeys.legal_whoTitle, LocaleKeys.legal_whoBody),
      (LocaleKeys.legal_whatTitle, LocaleKeys.legal_whatBody),
      (LocaleKeys.legal_whyTitle, LocaleKeys.legal_whyBody),
      (LocaleKeys.legal_whereTitle, LocaleKeys.legal_whereBody),
      (LocaleKeys.legal_basisTitle, LocaleKeys.legal_basisBody),
      (LocaleKeys.legal_howLongTitle, LocaleKeys.legal_howLongBody),
      (LocaleKeys.legal_rightsTitle, LocaleKeys.legal_rightsBody),
    ],
  );

  /// Kayıt formundaki kutuyla verilen onayın tam metni. Değişirse
  /// `AppConstants.consentVersion` artırılır.
  static const LegalText consent = LegalText(
    titleKey: LocaleKeys.legal_consentTitle,
    sections: [
      (LocaleKeys.legal_consentScopeTitle, LocaleKeys.legal_consentScopeBody),
      (LocaleKeys.legal_consentChildTitle, LocaleKeys.legal_consentChildBody),
      (LocaleKeys.legal_consentFreeTitle, LocaleKeys.legal_consentFreeBody),
    ],
  );
}
