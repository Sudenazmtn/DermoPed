import 'package:flutter/widgets.dart';

/// Tek eksenli temel padding sabitleri; kombinasyonlar `+` ile kurulur.
class AppPaddings {
  AppPaddings._();

  static const allXS = EdgeInsets.all(4);
  static const allM = EdgeInsets.all(8);
  static const allXL = EdgeInsets.all(12);
  static const allXXL = EdgeInsets.all(14);
  static const allXXXL = EdgeInsets.all(16);
  static const allGiant = EdgeInsets.all(20);
  static const allMega = EdgeInsets.all(24);

  static const horizontalXL = EdgeInsets.symmetric(horizontal: 12);
  static const horizontalXXL = EdgeInsets.symmetric(horizontal: 14);
  static const horizontalXXXL = EdgeInsets.symmetric(horizontal: 16);
  static const horizontalMega = EdgeInsets.symmetric(horizontal: 24);
  static const horizontalPill = EdgeInsets.symmetric(horizontal: 22);

  static const verticalXS = EdgeInsets.symmetric(vertical: 4);
  static const verticalS = EdgeInsets.symmetric(vertical: 6);
  static const verticalM = EdgeInsets.symmetric(vertical: 8);
  static const verticalL = EdgeInsets.symmetric(vertical: 10);
  static const verticalXXL = EdgeInsets.symmetric(vertical: 14);

  static const topS = EdgeInsets.only(top: 6);
  static const topXL = EdgeInsets.only(top: 12);
  static const bottomL = EdgeInsets.only(bottom: 10);
  static const bottomGiant = EdgeInsets.only(bottom: 20);
  static const bottomMega = EdgeInsets.only(bottom: 24);
  static const leftMega = EdgeInsets.only(left: 24);
  static const rightM = EdgeInsets.only(right: 8);

  /// Ekran kenar boşluğu: yanlar 24, üst 12.
  static const screen = EdgeInsets.fromLTRB(24, 12, 24, 0);
}
