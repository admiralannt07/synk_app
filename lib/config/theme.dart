import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Warna utama dari desain
  static const darkSapphire = Color(0xFF1A1A2E);
  static const nearBlack = Color(0xFF0D0D15);
  static const electricMagenta = Color(0xFFBE3455);
  static const vividCyan = Color(0xFF00F5D4);
  static const deepPurple = Color(0xFF4A2E6B);
  static const white = Color(0xFFFFFFFF);
  static const lightSlateGrey = Color(0xFFA9A9B2);

  // Gradien untuk background
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [darkSapphire, nearBlack],
  );

  // Tema aplikasi
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: nearBlack,
      primaryColor: vividCyan,
      colorScheme: const ColorScheme.dark(
        primary: vividCyan,
        secondary: electricMagenta,
        background: nearBlack,
        surface: darkSapphire,
      ),
      textTheme: TextTheme(
        // H1 / Judul Halaman
        displayLarge: GoogleFonts.montserrat(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: white,
        ),
        // H2 / Judul Lagu di Kartu
        displayMedium: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: white,
        ),
        // Subtitle / Nama Artis
        titleMedium: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: white,
        ),
        // Body / Teks Jurnal
        bodyMedium: GoogleFonts.montserrat(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: lightSlateGrey,
          height: 1.5,
        ),
        // Button & UI Text
        labelLarge: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: vividCyan,
          foregroundColor: nearBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: white.withOpacity(0.2), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: vividCyan, width: 1),
        ),
        hintStyle: GoogleFonts.montserrat(
          color: lightSlateGrey,
          fontSize: 14,
        ),
        contentPadding: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: GoogleFonts.montserrat(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: white,
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }

  // Glassmorphism style
  static BoxDecoration glassmorphism({double opacity = 0.1}) {
    return BoxDecoration(
      color: white.withOpacity(opacity),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: white.withOpacity(0.2),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          spreadRadius: 0,
        ),
      ],
    );
  }
}