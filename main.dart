import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const GameRentalApp());
}

class GameRentalApp extends StatelessWidget {
  const GameRentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PEKAN APLIKASI',
      home: LoginPage(),
    );
  }
}