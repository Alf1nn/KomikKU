import 'package:flutter/material.dart';
import 'pages/main_page.dart';

void main() {
  runApp(const KomikApp());
}

class KomikApp extends StatelessWidget {
  const KomikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KomikKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const MainPage(),
    );
  }
}