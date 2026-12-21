import 'dart:async';

import 'package:dsw60253/services/auth_service.dart';
import 'package:dsw60253/utils/app_colors.dart';
import 'package:dsw60253/utils/app_images.dart';
import 'package:dsw60253/utils/app_texts.dart';
import 'package:dsw60253/views/home/home_view.dart';
import 'package:dsw60253/views/register/register_view.dart';
import 'package:dsw60253/views/widgets/basic_text_form_field.dart';
import 'package:flutter/material.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String value) {
    final trimmed = value.trim();
    return trimmed.contains('@') && trimmed.contains('.');
  }

  Future<void> _onSignInPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    String? emailErr;
    String? passErr;

    if (!_isValidEmail(email)) {
      emailErr = AppTexts.invalidEmail;
    }
    if (password.length < 6) {
      passErr = AppTexts.invalidPassword;
    }

    if (emailErr != null || passErr != null) {
      setState(() {
        _emailError = emailErr;
        _passwordError = passErr;
      });
      return;
    }

    final isValid = await _authService.validateCredentials(
      email: email,
      password: password,
    );

    if (!isValid) {
      setState(() {
        _emailError = AppTexts.wrongCredentials;
        _passwordError = AppTexts.wrongCredentials;
      });
      return;
    }

    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    await _authService.setLoggedIn(value: true);

    if (!mounted) {
      return;
    }

    await Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const HomeView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: <Widget>[
                const SizedBox(height: 62),
                Image.asset(AppImages.logo),
                const SizedBox(height: 21),
                const Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    AppTexts.signIn,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purpleColor,
                    ),
                  ),
                ),
                const SizedBox(height: 46),
                BasicTextFormField(
                  controller: _emailController,
                  hintText: AppTexts.emailOrUserName,
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.emailAddress,
                  errorText: _emailError,
                ),
                const SizedBox(height: 40),
                BasicTextFormField(
                  controller: _passwordController,
                  hintText: AppTexts.password,
                  prefixIcon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  errorText: _passwordError,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.black54,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Test login: ${AppTexts.defaultEmail} / ${AppTexts.defaultPassword}',
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      AppTexts.forgetPassword,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.purpleColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonPurpleColor,
                      foregroundColor: AppColors.whiteColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      unawaited(_onSignInPressed());
                    },
                    child: const Text(
                      AppTexts.signIn,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                // Компенсация высоты вырезанного блока соцсетей из Figma
                const SizedBox(height: 150),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      AppTexts.dontHaveAccount,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.purpleColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        unawaited(
                          Navigator.push<void>(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => const RegisterView(),
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        AppTexts.signUp,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.purpleColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
