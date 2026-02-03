import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light; // Varsayılan: Aydınlık

  bool get isDarkMode => themeMode == ThemeMode.dark;

  // Modu Değiştir (Toggle)
  void toggleTheme(bool isOn) {
    themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Tüm sayfaları uyar: "Renkler değişti!"
  }
}

class MyThemes {
  // AYDINLIK TEMA (LIGHT)
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    cardColor: Colors.white,
    colorScheme: ColorScheme.light(),
    textTheme: GoogleFonts.fredokaTextTheme().apply(
      bodyColor: Colors.black87,
      displayColor: Colors.black87,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87, // Yazı ve ikon rengi
      elevation: 0,
    ),
  );

  // KARANLIK TEMA (DARK)
  static final darkTheme = ThemeData(
      scaffoldBackgroundColor: Color(0xFF121212), // Tam siyah değil, göz yormayan koyu gri
      cardColor: Color(0xFF1E1E1E),
      colorScheme: ColorScheme.dark(),
      textTheme: GoogleFonts.fredokaTextTheme().apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: Color(0xFF1E1E1E), // Dialog kutuları koyu olsun
        titleTextStyle: TextStyle(color: Colors.white),
        contentTextStyle: TextStyle(color: Colors.white70),
      )
  );
}