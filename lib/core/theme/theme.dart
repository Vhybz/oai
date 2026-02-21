
import 'package:flutter/material.dart';

class CyberpunkTheme {
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF9C27B0),
    scaffoldBackgroundColor: const Color(0xFF0D0D0D),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF9C27B0),
      secondary: Color(0xFF03A9F4),
      background: Color(0xFF0D0D0D),
      surface: Color(0xFF1A1A1A),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: Colors.white,
      onSurface: Colors.white,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      displayMedium: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      displaySmall: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      headlineLarge: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      headlineMedium: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      headlineSmall: TextStyle(fontFamily: 'Cyberpunk', color: Colors.white, shadows: [
        Shadow(color: const Color(0xFF9C27B0).withOpacity(0.7), blurRadius: 10)
      ]),
      titleLarge: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      titleMedium: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      titleSmall: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      bodyLarge: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      bodyMedium: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      bodySmall: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      labelLarge: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      labelMedium: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
      labelSmall: const TextStyle(fontFamily: 'Cyberpunk', color: Colors.white),
    ),
  );
}
