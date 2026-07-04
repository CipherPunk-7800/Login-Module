import 'package:flutter/material.dart';
import 'package:login_module/screens/login_screen.dart';
import 'package:login_module/theme/app_colors.dart';
import 'package:login_module/theme/app_typography.dart';

void main() {
  runApp(const LoginModuleApp());
}

class LoginModuleApp extends StatelessWidget {
  const LoginModuleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STI College Baliuag',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.loginButton,
          brightness: Brightness.light,
        ),
        textTheme: AppTypography.textTheme(),
      ),
      home: const LoginScreen(),
    );
  }
}
