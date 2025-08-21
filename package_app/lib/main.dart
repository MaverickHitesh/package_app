import 'package:flutter/material.dart';
import 'package:package_app/home_screen.dart';

void main() {
  runApp(const PackageApp());
}

class PackageApp extends StatelessWidget {
  const PackageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}