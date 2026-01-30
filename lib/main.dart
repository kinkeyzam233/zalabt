import 'package:flutter/material.dart';
import 'landing_page.dart'; // ✅ Import LandingPage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zala.bt',
      theme: ThemeData(
        primaryColor: const Color(0xFF1E6B8A),
      ),
      home: LandingPage(), // ✅ No const
    );
  }
}
