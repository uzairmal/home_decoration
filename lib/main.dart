import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/onboarding_viewmodel.dart';
import 'viewmodels/otp_viewmodel.dart';

import 'views/splash/splash_screen.dart';
import 'views/onboarding/onboarding_screen.dart';
import 'views/auth/sign_up_screen.dart';
import 'views/auth/sign_in_screen.dart';
import 'views/auth/forgot_password_screen.dart';
import 'views/auth/otp_screen.dart';
import 'views/auth/reset_password_screen.dart';
import 'views/auth/password_success_screen.dart';
import 'views/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => OnboardingViewModel()),
        ChangeNotifierProvider(create: (_) => OTPViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Decorify',
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        routes: {
          '/onboarding': (_) =>  OnboardingScreen(),
          '/signup': (_) => const SignUpScreen(),
          '/signin': (_) => const SignInScreen(),
          '/forgot-password': (_) => const ForgotPasswordScreen(),
          '/verify-otp': (_) => const OTPVerificationScreen(),
          '/reset-password': (_) => const ResetPasswordScreen(),
          '/password-success': (_) => const PasswordSuccessScreen(),
          '/home': (_) => const HomePage(),
        },
      ),
    );
  }
}
