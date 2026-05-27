import 'package:flash_cart/screens/home/home_screen.dart';
import 'package:flash_cart/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flash_cart/screens/home/navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flash Cart',

      home: Navigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

