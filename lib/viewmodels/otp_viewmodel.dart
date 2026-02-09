import 'package:flutter/material.dart';

class OTPViewModel extends ChangeNotifier {
  List<String> otp = ['', '', ''];
  List<TextEditingController> controllers = [];
  List<FocusNode> focusNodes = [];
  int resendTimer = 60;
  bool isLoading = false;

  OTPViewModel() {
    for (int i = 0; i < 3; i++) {
      controllers.add(TextEditingController());
      focusNodes.add(FocusNode());
    }
  }

  void updateOTP(int index, String value, BuildContext context) {
    if (value.isNotEmpty) {
      otp[index] = value;

      // Move to next field
      if (index < 2) {
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      } else {
        // All fields filled, submit automatically
        _submitOTP(context);
      }
    } else {
      otp[index] = '';

      // Move to previous field when deleting
      if (index > 0) {
        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
      }
    }

    notifyListeners();
  }

  void _submitOTP(BuildContext context) {
    isLoading = true;
    notifyListeners();

    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      isLoading = false;
      notifyListeners();

      // Navigate to reset password screen
      Navigator.pushReplacementNamed(context, '/reset-password');
    });
  }

  void resendOTP() {
    resendTimer = 60;
    notifyListeners();

    // Start the timer again
    _startTimer();
  }

  void startTimer() {
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (resendTimer > 0) {
        resendTimer--;
        notifyListeners();
        _startTimer();
      }
    });
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}