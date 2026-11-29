import 'package:flutter/material.dart';
import 'loading_screen.dart';

void main() {
  runApp(const NetTimeApp());
}

class NetTimeApp extends StatelessWidget {
  const NetTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NetTime',
      theme: ThemeData.dark(),
      home: const LoadingScreen(),
    );
  }
}