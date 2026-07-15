import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PokeAssetApp());
}

class PokeAssetApp extends StatelessWidget {
  const PokeAssetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PokeAsset Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
      ),
      home: const HomeScreen(),
    );
  }
}