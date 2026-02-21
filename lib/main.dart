
import 'package:flutter/material.dart';
import 'package:oai/core/theme/theme.dart';
import 'package:oai/features/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline AI – Cyberpunk Edition',
      theme: CyberpunkTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
