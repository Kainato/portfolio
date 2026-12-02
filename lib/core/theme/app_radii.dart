import 'package:flutter/material.dart';

abstract final class AppRadii {
  static const micro = 6.0;
  static const card = 12.0;
  static const panel = 16.0;
  static const phone = 32.0;
  static const pill = 999.0;

  static const microBorder = BorderRadius.all(Radius.circular(micro));
  static const cardBorder = BorderRadius.all(Radius.circular(card));
  static const panelBorder = BorderRadius.all(Radius.circular(panel));
  static const phoneBorder = BorderRadius.all(Radius.circular(phone));
  static const pillBorder = BorderRadius.all(Radius.circular(pill));
}
