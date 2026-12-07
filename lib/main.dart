import 'package:flutter/material.dart';
import '01.beranda.dart';


const Color kTeal = Color(0xFF0E7C93);
const Color kTealMuda = Color(0xFF7FB8C6);
const Color kLatar = Color(0xFFEFF3F5);
const Color kAbu = Color(0xFF9E9E9E);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warung Nasi Goreng Kalcer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kTeal),
        scaffoldBackgroundColor: kLatar,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
