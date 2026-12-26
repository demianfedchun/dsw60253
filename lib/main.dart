import 'package:dsw60253/services/auth_service.dart';
import 'package:dsw60253/utils/app_colors.dart';
import 'package:dsw60253/utils/app_texts.dart';
import 'package:dsw60253/views/home/home_view.dart';
import 'package:dsw60253/views/login/login_views.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isLoggedIn = await AuthService().isLoggedIn();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppTexts.appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purpleColor),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const HomeView() : const LoginView(),
    ),
  );
}
