import 'package:material_ui/material_ui.dart';

/// Tasarımdaki renk paleti; renk literal'i yalnızca bu dosyada yazılır.
class AppColors {
  AppColors._();

  static const bg = Color(0xFFF4F3FF);
  static const ink = Color(0xFF17162B);
  static const muted = Color(0xFF55536F);
  static const mutedSoft = Color(0xFF6A6884);
  static const violet = Color(0xFF4B3BEF);
  static const violetSoft = Color(0xFFEEECFB);
  static const violetBar = Color(0xFF8E84FF);
  static const violetTint = Color(0xFFE4E1FF);
  static const lime = Color(0xFFD9F65A);
  static const amber = Color(0xFFFFB020);
  static const amberSoft = Color(0xFFFFF4DE);
  static const amberInk = Color(0xFF8A5300);
  static const green = Color(0xFF157A47);
  static const greenSoft = Color(0xFFE3F8EC);
  static const greenDot = Color(0xFF7CE3A6);
  static const dark = Color(0xFF111019);
  static const darkCard = Color(0xFF23212F);
  static const darkText = Color(0xFFD6D4EA);
  static const white = Color(0xFFFFFFFF);
  static const transparent = Colors.transparent;

  /// Mor zemin üstünde yarı saydam beyaz etiket ve çubuk zeminleri.
  static const whiteGlass = Color(0x2EFFFFFF);
  static const whiteGlassSoft = Color(0x29FFFFFF);
  static const whiteTrack = Color(0x38FFFFFF);

  /// Fotoğraf üstündeki koyu yarı saydam haplar.
  static const inkOverlay = Color(0xC711162B);
  static const darkOverlay = Color(0xB8111019);
  static const darkOverlayStrong = Color(0xC7111019);

  /// Alt gezinme çubuğu.
  static const navActive = Color(0xFF2C2A40);
  static const navInactive = Color(0xFFC9C7E0);

  /// Karşılama ekranındaki örnek cilt çizimi.
  static const skinLight = Color(0xFFF7D6BC);
  static const skinDark = Color(0xFFE9B391);
  static const skinSpot = Color(0xFFD9776A);
  static const skinSpotDeep = Color(0xFFCF6658);

  /// Mock modda gösterilen örnek ısı haritası (merkezden dışa).
  static const heatSample = [
    Color(0xB8FF2828),
    Color(0x8CFF8C00),
    Color(0x47FFE100),
    Color(0x1F5078FF),
    Color(0x005078FF),
  ];
  static const heatSampleStops = [0.0, 0.26, 0.48, 0.78, 1.0];

  /// Isı haritası lejantı (düşük → yüksek).
  static const heatLegend = [
    Color(0xFF5078FF),
    Color(0xFFFFE100),
    Color(0xFFFF8C00),
    Color(0xFFFF2828),
  ];
}
