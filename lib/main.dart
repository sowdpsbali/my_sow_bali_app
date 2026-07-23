import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'config/app_theme.dart';

void main() {
  runApp(const MySOWBaliApp());
}

class MySOWBaliApp extends StatelessWidget {
  const MySOWBaliApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MySOWBali',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MySOWBali'), centerTitle: true),
      body: const Center(
        child: Text(
          'Selamat Datang di MySOWBali',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
