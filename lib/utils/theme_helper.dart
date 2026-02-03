import 'package:flutter/material.dart';

class ThemeHelper {
  // Sevimli ve canlı pastel renkler listesi
  static final List<Color> cardColors = [
    Color(0xFFFF8A80), // Tatlı Kırmızı
    Color(0xFFFFD180), // Turuncu
    Color(0xFF80D8FF), // Açık Mavi
    Color(0xFFA7FFEB), // Turkuaz
    Color(0xFFCCFF90), // Açık Yeşil
    Color(0xFFCF93D9), // Mor
    Color(0xFFFF80AB), // Pembe
    Color(0xFF8C9EFF), // İndigo
  ];

  // İndekse göre renk getiren fonksiyon
  static Color getColor(int index) {
    return cardColors[index % cardColors.length];
  }
}