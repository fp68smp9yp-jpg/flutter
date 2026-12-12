import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFFFAF8F2);
  static const Color surfaceCard = Color(0xFFF5F2EA);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2DDD0);

  static const Color darkPrimary = Color(0xFF181815);
  static const Color darkText = Color(0xFF1C1B18);
  static const Color mutedText = Color(0xFF757167);

  static const Color accentGold = Color(0xFFC7A464);

  // Статусы столов: зелёный = занят, оранжевый = бронь, белый = свободен
  static const Color tableOccupied = Color(0xFF4F5D4B);
  static const Color tableReserved = Color(0xFFF3E8D2);
  static const Color tableFree = Color(0xFFFFFFFF);

  // Статусы бейджей
  static const Color badgeSuccessBg = Color(0xFFE6ECE3);
  static const Color badgeSuccessText = Color(0xFF3E523A);
  static const Color badgeWarningBg = Color(0xFFF4EAD5);
  static const Color badgeWarningText = Color(0xFF8A6424);
  static const Color badgeDangerBg = Color(0xFFF5E1DF);
  static const Color badgeDangerText = Color(0xFF9E3B33);
}