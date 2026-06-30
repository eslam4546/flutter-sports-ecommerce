// lib/main.dart
import 'package:flutter/material.dart';
import 'package:sportshop/features/Auth/screens/LoginScreen.dart';
import 'core/theme/AppColors.dart';
import 'features/main_navigation/screens/MainNavigationScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store App',

      theme: ThemeData(
        primaryColor: AppColors.primaryColor,

        scaffoldBackgroundColor: AppColors.backgroundColor,
        useMaterial3: true,
      ),


      home: const LoginScreen(),
    );
  }
}