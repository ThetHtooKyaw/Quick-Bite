import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/main_navigation/main_tab_screen.dart';
import 'package:food_delivery/screens/on_boarding/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Metropolis",
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.white),
        // useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
