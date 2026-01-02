import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const ConstructionDPRApp());
}

class ConstructionDPRApp extends StatelessWidget {
  const ConstructionDPRApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Construction DPR Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B35),
          primary: const Color(0xFFFF6B35),
          secondary: const Color(0xFF004E89),
          tertiary: const Color(0xFF1A936F),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Color(0xFFFF6B35),
          foregroundColor: Colors.white,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}