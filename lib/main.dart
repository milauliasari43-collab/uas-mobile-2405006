import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const KatalogKulinerApp());
}

class KatalogKulinerApp extends StatelessWidget {
  const KatalogKulinerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kopi & Rasa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
