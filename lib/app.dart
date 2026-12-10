import 'package:flutter/material.dart';
import 'package:qxlstudent/Screens/authentication/splash_screen.dart';
import 'package:qxlstudent/Theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}