import 'package:flutter/material.dart';
import 'core/theme/maison_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MaisonApp());
}

class MaisonApp extends StatelessWidget {
  const MaisonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAISON',
      debugShowCheckedModeBanner: false,
      theme: MaisonTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}