import 'package:dsw60253/utils/app_texts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _registeredEmailKey = 'registered_email';
  static const String _registeredPasswordKey = 'registered_password';

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> setLoggedIn({required bool value}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  Future<void> registerUser({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_registeredEmailKey, email.trim());
    await prefs.setString(_registeredPasswordKey, password);
  }

  Future<bool> validateCredentials({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim();
    if (normalizedEmail == AppTexts.defaultEmail &&
        password == AppTexts.defaultPassword) {
      return true;
    }

    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_registeredEmailKey);
    final savedPassword = prefs.getString(_registeredPasswordKey);

    return savedEmail != null &&
        savedPassword != null &&
        normalizedEmail == savedEmail &&
        password == savedPassword;
  }
}

