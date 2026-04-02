import 'package:flutter/material.dart';
import 'core/constants/app_strings.dart';
import 'core/utils/theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const NoorAIApp());
}

class NoorAIApp extends StatelessWidget {
  const NoorAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
