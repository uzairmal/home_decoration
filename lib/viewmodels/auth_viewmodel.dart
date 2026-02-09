import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool obscurePassword = true;
  bool obscureNew = true;
  bool obscureConfirm = true;
  bool agreeToTerms = false;
  bool rememberMe = false;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleNewPassword() {
    obscureNew = !obscureNew;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  void toggleTerms(bool? value) {
    agreeToTerms = value ?? false;
    notifyListeners();
  }

  void toggleRememberMe(bool? value) {
    rememberMe = value ?? false;
    notifyListeners();
  }

  Future<void> signUp(BuildContext context, {required String email, required String password}) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    isLoading = false;
    notifyListeners();
    Navigator.pushReplacementNamed(context, '/home');
  }

  Future<void> signIn(BuildContext context, {required String email, required String password}) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    isLoading = false;
    notifyListeners();
    Navigator.pushReplacementNamed(context, '/home');
  }

  Future<void> sendOTP(BuildContext context, {required String email}) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    isLoading = false;
    notifyListeners();
    Navigator.pushNamed(context, '/verify-otp');
  }

  Future<void> resetPassword(BuildContext context, {required String newPassword}) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    isLoading = false;
    notifyListeners();
    Navigator.pushReplacementNamed(context, '/password-success');
  }
}