import 'dart:async';

import 'package:dsw60253/services/auth_service.dart';
import 'package:dsw60253/utils/app_colors.dart';
import 'package:dsw60253/utils/app_texts.dart';
import 'package:dsw60253/views/widgets/basic_text_form_field.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();
  final AuthService _authService = AuthService();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _onSignUpPressed() async {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    String? nameErr;
    String? emailErr;
    String? passErr;
    String? confirmErr;

    if (fullName.isEmpty) {
      nameErr = AppTexts.emptyFullName;
    }
    if (!email.contains('@') || !email.contains('.')) {
      emailErr = AppTexts.invalidEmail;
    }
    if (password.length < 6) {
      passErr = AppTexts.invalidPassword;
    }
    if (confirmPassword != password) {
      confirmErr = AppTexts.passwordsDoNotMatch;
    }

    if (nameErr != null ||
        emailErr != null ||
        passErr != null ||
        confirmErr != null) {
      setState(() {
        _nameError = nameErr;
        _emailError = emailErr;
        _passwordError = passErr;
        _confirmPasswordError = confirmErr;
      });
      return;
    }

    await _authService.registerUser(email: email, password: password);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account registered! You can sign in now.'),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: Stack(
          children: <Widget>[
            // Декоративные фиолетовые круги в правом верхнем углу по макету Figma
            Positioned(
              top: -45,
              right: 25,
              child: Container(
                width: 115,
                height: 115,
                decoration: const BoxDecoration(
                  color: AppColors.purpleColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: -20,
              right: -45,
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: AppColors.buttonPurpleColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SizedBox(height: 36),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.arrow_back_ios,
                            size: 16,
                            color: AppColors.purpleColor,
                          ),
                          Text(
                            AppTexts.back,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.purpleColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 60),
                    const Text(
                      AppTexts.signUp,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: AppColors.purpleColor,
                      ),
                    ),
                    const SizedBox(height: 40),
                    BasicTextFormField(
                      controller: _fullNameController,
                      hintText: AppTexts.fullName,
                      prefixIcon: Icons.person_outline,
                      errorText: _nameError,
                    ),
                    const SizedBox(height: 32),
                    BasicTextFormField(
                      controller: _emailController,
                      hintText: AppTexts.email,
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      errorText: _emailError,
                    ),
                    const SizedBox(height: 32),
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
                    const SizedBox(height: 32),
                    BasicTextFormField(
                      controller: _confirmPasswordController,
                      hintText: AppTexts.confirmPassword,
                      prefixIcon: Icons.lock_outline,
                      obscureText: _obscureConfirmPassword,
                      errorText: _confirmPasswordError,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: Colors.black54,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 56),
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
                          unawaited(_onSignUpPressed());
                        },
                        child: const Text(
                          AppTexts.signUp,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Text(
                          AppTexts.alreadyHaveAccount,
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.purpleColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text(
                            AppTexts.signIn,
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
          ],
        ),
      ),
    );
  }
}
